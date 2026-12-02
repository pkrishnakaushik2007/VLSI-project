`timescale 1ns/1ps

// 4-bit registered carry-look-ahead adder.
// The input registers and output registers match the Part-I CLA datapath.
module cla4_registered_xdc (
    input  wire       clk,
    input  wire       rst,
    input  wire       ce,
    input  wire [3:0] a,
    input  wire [3:0] b,
    input  wire       cin,
    output reg  [3:0] sum,
    output reg        cout,
    output reg  [7:0] debug
);
    reg [3:0] a_reg;
    reg [3:0] b_reg;
    reg       cin_reg;

    wire [3:0] p;
    wire [3:0] g;
    wire c1;
    wire c2;
    wire c3;
    wire c4;

    assign p = a_reg ^ b_reg;
    assign g = a_reg & b_reg;

    assign c1 = g[0] | (p[0] & cin_reg);

    assign c2 = g[1] |
                (p[1] & g[0]) |
                (p[1] & p[0] & cin_reg);

    assign c3 = g[2] |
                (p[2] & g[1]) |
                (p[2] & p[1] & g[0]) |
                (p[2] & p[1] & p[0] & cin_reg);

    assign c4 = g[3] |
                (p[3] & g[2]) |
                (p[3] & p[2] & g[1]) |
                (p[3] & p[2] & p[1] & g[0]) |
                (p[3] & p[2] & p[1] & p[0] & cin_reg);

    always @(posedge clk) begin
        if (rst) begin
            a_reg <= 4'b0000;
            b_reg <= 4'b0000;
            cin_reg <= 1'b0;
            sum <= 4'b0000;
            cout <= 1'b0;
            debug <= 8'b00000000;
        end else if (ce) begin
            // Output registers capture the result of the previously sampled inputs.
            sum[0] <= p[0] ^ cin_reg;
            sum[1] <= p[1] ^ c1;
            sum[2] <= p[2] ^ c2;
            sum[3] <= p[3] ^ c3;
            cout <= c4;

            // debug[0] is reserved; debug[7:1] expose Cin, P0, G0, C1..C4.
            debug <= {c4, c3, c2, c1, g[0], p[0], cin_reg, 1'b0};

            a_reg <= a;
            b_reg <= b;
            cin_reg <= cin;
        end
    end
endmodule

// Top-level module name and every external port name/width match boolean (3)(1).xdc.
// XDC button assignment: btnC=reset, btnU=Cin, btnL=scope-test enable, btnR=spare.
// Switch assignment: sw[3:0]=A, sw[7:4]=B. ja[3:0]=SUM, ja[4]=Cout.
module fpga_top #(
    parameter integer SCOPE_DIV = 50000
) (
    input  wire        clk100,
    input  wire [15:0] sw,
    input  wire        btnC,
    input  wire        btnU,
    input  wire        btnL,
    input  wire        btnR,
    output wire [15:0] led,
    output wire [7:0]  ja,
    output wire [7:0]  jb
);
    reg [31:0] scope_count;
    reg        scope_clk;
    wire       scope_tick;
    wire       update_enable;

    wire [3:0] sum_value;
    wire       carry_value;
    wire [7:0] debug_value;

    assign scope_tick = (scope_count == (SCOPE_DIV - 1));
    assign update_enable = (!btnL) || scope_tick;

    always @(posedge clk100) begin
        if (btnC) begin
            scope_count <= 32'd0;
            scope_clk <= 1'b0;
        end else if (scope_tick) begin
            scope_count <= 32'd0;
            scope_clk <= ~scope_clk;
        end else begin
            scope_count <= scope_count + 1'b1;
        end
    end

    cla4_registered_xdc u_cla4 (
        .clk(clk100),
        .rst(btnC),
        .ce(update_enable),
        .a(sw[3:0]),
        .b(sw[7:4]),
        .cin(btnU),
        .sum(sum_value),
        .cout(carry_value),
        .debug(debug_value)
    );

    // PmodA: 4-bit sum in ja[3:0], carry-out in ja[4], remaining pins low.
    assign ja = {3'b000, carry_value, sum_value};

    // LEDs: result/carry plus board-control indicators.
    assign led = {8'b00000000, btnR, btnL, btnU, carry_value, sum_value};

    // PmodB: jb[0]=divided scope clock, jb[1]=Cin, jb[2]=P0, jb[3]=G0,
    // jb[4]=C1, jb[5]=C2, jb[6]=C3, jb[7]=C4.
    assign jb = {debug_value[7:1], scope_clk};
endmodule
