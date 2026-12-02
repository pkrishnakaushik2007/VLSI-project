`timescale 1ns/1ps

// Standalone combinational SIMD-reconfigurable 8-bit adder.
// Both 4-bit CLA sections are written independently inside this module.
module simd8_comb_xdc (
    input  wire [7:0] a,
    input  wire [7:0] b,
    input  wire       cin,
    input  wire       simd_mode,
    output wire [7:0] sum,
    output wire [1:0] cout,
    output wire [7:0] debug
);
    wire [3:0] p0;
    wire [3:0] g0;
    wire [3:0] p1;
    wire [3:0] g1;

    wire c0_1;
    wire c0_2;
    wire c0_3;
    wire c0_4;
    wire c1_1;
    wire c1_2;
    wire c1_3;
    wire c1_4;
    wire cin1;

    // CLA0: lower 4-bit block.
    assign p0 = a[3:0] ^ b[3:0];
    assign g0 = a[3:0] & b[3:0];

    assign c0_1 = g0[0] | (p0[0] & cin);
    assign c0_2 = g0[1] | (p0[1] & g0[0]) | (p0[1] & p0[0] & cin);
    assign c0_3 = g0[2] | (p0[2] & g0[1]) | (p0[2] & p0[1] & g0[0]) |
                  (p0[2] & p0[1] & p0[0] & cin);
    assign c0_4 = g0[3] | (p0[3] & g0[2]) | (p0[3] & p0[2] & g0[1]) |
                  (p0[3] & p0[2] & p0[1] & g0[0]) |
                  (p0[3] & p0[2] & p0[1] & p0[0] & cin);

    assign sum[0] = p0[0] ^ cin;
    assign sum[1] = p0[1] ^ c0_1;
    assign sum[2] = p0[2] ^ c0_2;
    assign sum[3] = p0[3] ^ c0_3;

    // Carry gate: 8-bit mode passes c0_4; dual-4-bit mode forces CLA1 Cin low.
    assign cin1 = simd_mode ? 1'b0 : c0_4;

    // CLA1: upper 4-bit block, written independently from CLA0.
    assign p1 = a[7:4] ^ b[7:4];
    assign g1 = a[7:4] & b[7:4];

    assign c1_1 = g1[0] | (p1[0] & cin1);
    assign c1_2 = g1[1] | (p1[1] & g1[0]) | (p1[1] & p1[0] & cin1);
    assign c1_3 = g1[2] | (p1[2] & g1[1]) | (p1[2] & p1[1] & g1[0]) |
                  (p1[2] & p1[1] & p1[0] & cin1);
    assign c1_4 = g1[3] | (p1[3] & g1[2]) | (p1[3] & p1[2] & g1[1]) |
                  (p1[3] & p1[2] & p1[1] & g1[0]) |
                  (p1[3] & p1[2] & p1[1] & p1[0] & cin1);

    assign sum[4] = p1[0] ^ cin1;
    assign sum[5] = p1[1] ^ c1_1;
    assign sum[6] = p1[2] ^ c1_2;
    assign sum[7] = p1[3] ^ c1_3;

    // Mode 0: cout[0]=inter-block carry, cout[1]=final 8-bit carry.
    // Mode 1: cout[0]=low-nibble carry, cout[1]=high-nibble carry.
    assign cout = {c1_4, c0_4};

    assign debug = {c1_4, c0_4, c0_3, c0_2, c0_1, cin1, cin, simd_mode};
endmodule

// Top-level module and all ports/widths exactly match boolean (3)(1).xdc.
// Switch assignment: sw[7:0]=A, sw[15:8]=B; btnU=Cin; btnR=SIMD_MODE.
// btnC is active-high reset; btnL selects slow scope-test updates.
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
    reg [7:0]  sum_reg;
    reg [1:0]  cout_reg;
    reg [7:0]  debug_reg;

    wire [7:0] sum_comb;
    wire [1:0] cout_comb;
    wire [7:0] debug_comb;
    wire scope_tick;
    wire update_enable;

    assign scope_tick = (scope_count == (SCOPE_DIV - 1));
    assign update_enable = (!btnL) || scope_tick;

    // The scope clock is a divided debug signal, not a generated logic clock.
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

    simd8_comb_xdc u_simd8 (
        .a(sw[7:0]),
        .b(sw[15:8]),
        .cin(btnU),
        .simd_mode(btnR),
        .sum(sum_comb),
        .cout(cout_comb),
        .debug(debug_comb)
    );

    // Register the combinational adder result. In scope-test mode this only
    // updates on the divided-clock enable; in normal mode it updates each cycle.
    always @(posedge clk100) begin
        if (btnC) begin
            sum_reg <= 8'h00;
            cout_reg <= 2'b00;
            debug_reg <= 8'h00;
        end else if (update_enable) begin
            sum_reg <= sum_comb;
            cout_reg <= cout_comb;
            debug_reg <= debug_comb;
        end
    end

    // PmodA carries the complete SUM[7:0].
    assign ja = sum_reg;

    // LEDs: [7:0]=SUM, [8]=low carry, [9]=upper/final carry, [10]=Cin, [11]=SIMD mode, [12]=scope mode.
    assign led = {3'b000, btnL, btnR, btnU, cout_reg, sum_reg};

    // PmodB: jb[0]=divided scope clock, jb[1]=Cin, jb[2]=upper-block Cin,
    // jb[3]=C1, jb[4]=C2, jb[5]=C3, jb[6]=low-block carry, jb[7]=high/final carry.
    assign jb = {debug_reg[7:1], scope_clk};
endmodule
