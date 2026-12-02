`timescale 1ns/1ps

module tb_kkcla4_xdcfix;
    reg clk100;
    reg [15:0] sw;
    reg btnC;
    reg btnU;
    reg btnL;
    reg btnR;
    wire [15:0] led;
    wire [7:0] ja;
    wire [7:0] jb;

    integer ai;
    integer bi;
    integer ci;
    integer errors;
    integer tested;
    reg [4:0] expected;

    fpga_top #(.SCOPE_DIV(4)) dut (
        .clk100(clk100),
        .sw(sw),
        .btnC(btnC),
        .btnU(btnU),
        .btnL(btnL),
        .btnR(btnR),
        .led(led),
        .ja(ja),
        .jb(jb)
    );

    always #5 clk100 = ~clk100;

    initial begin
        clk100 = 1'b0;
        sw = 16'h0000;
        btnC = 1'b1;
        btnU = 1'b0;
        btnL = 1'b0;
        btnR = 1'b0;
        errors = 0;
        tested = 0;
        expected = 5'b00000;

        repeat (2) @(posedge clk100);
        @(negedge clk100);
        btnC = 1'b0;

        $display("CLA4 XDC-top test: 512 operand/Cin combinations");

        for (ai = 0; ai < 16; ai = ai + 1) begin
            for (bi = 0; bi < 16; bi = bi + 1) begin
                for (ci = 0; ci < 2; ci = ci + 1) begin
                    @(negedge clk100);
                    sw[3:0] = ai;
                    sw[7:4] = bi;
                    btnU = ci;
                    btnL = 1'b0;
                    expected = {1'b0, sw[3:0]} + {1'b0, sw[7:4]} + btnU;

                    // The CLA has an input-register bank followed by an output-register bank.
                    @(posedge clk100);
                    @(posedge clk100);
                    #1;
                    tested = tested + 1;

                    if (ja[4:0] !== expected) begin
                        if (errors < 10)
                            $display("ERROR A=%h B=%h Cin=%b expected=%h actual=%h",
                                     sw[3:0], sw[7:4], btnU, expected, ja[4:0]);
                        errors = errors + 1;
                    end
                end
            end
        end

        // Verify BTN2/btnL scope mode: output must wait for divided-clock enables.
        @(negedge clk100);
        sw[3:0] = 4'hF;
        sw[7:4] = 4'h0;
        btnU = 1'b1;
        btnL = 1'b1;
        expected = 5'h10;
        @(jb[0]);
        @(jb[0]);
        #1;
        if (ja[4:0] !== expected) begin
            $display("SCOPE-MODE ERROR expected=%h actual=%h", expected, ja[4:0]);
            errors = errors + 1;
        end

        if (errors == 0)
            $display("PASS: CLA4 top-level passed %0d arithmetic cases and scope-enable check.", tested);
        else
            $display("FAIL: CLA4 top-level found %0d errors.", errors);
        $finish;
    end
endmodule
