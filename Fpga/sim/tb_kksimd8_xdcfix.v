`timescale 1ns/1ps

module tb_kksimd8_xdcfix;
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
    integer mode_i;
    integer errors;
    integer tested;
    reg [8:0] expected_full;
    reg [4:0] expected_low;
    reg [4:0] expected_high;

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
        expected_full = 9'd0;
        expected_low = 5'd0;
        expected_high = 5'd0;

        repeat (2) @(posedge clk100);
        @(negedge clk100);
        btnC = 1'b0;

        $display("SIMD8 XDC-top test: 262144 input/mode combinations");

        for (mode_i = 0; mode_i < 2; mode_i = mode_i + 1) begin
            for (ai = 0; ai < 256; ai = ai + 1) begin
                for (bi = 0; bi < 256; bi = bi + 1) begin
                    for (ci = 0; ci < 2; ci = ci + 1) begin
                        @(negedge clk100);
                        sw[7:0] = ai;
                        sw[15:8] = bi;
                        btnU = ci;
                        btnR = mode_i;
                        btnL = 1'b0;

                        expected_low = {1'b0, sw[3:0]} +
                                       {1'b0, sw[11:8]} + btnU;

                        if (mode_i == 0) begin
                            expected_full = {1'b0, sw[7:0]} +
                                            {1'b0, sw[15:8]} + btnU;
                        end else begin
                            expected_high = {1'b0, sw[15:12]} +
                                            {1'b0, sw[7:4]};
                        end

                        // The SIMD core is combinational; fpga_top captures its result
                        // on the next rising edge of clk100 (or divided enable in scope mode).
                        @(posedge clk100);
                        #1;
                        tested = tested + 1;

                        if (mode_i == 0) begin
                            if ((ja !== expected_full[7:0]) ||
                                (led[8] !== expected_low[4]) ||
                                (led[9] !== expected_full[8])) begin
                                if (errors < 10)
                                    $display("MODE0 ERROR A=%h B=%h Cin=%b exp_sum=%h got_sum=%h exp_carries=%b%b got_carries=%b%b",
                                             sw[7:0], sw[15:8], btnU,
                                             expected_full[7:0], ja,
                                             expected_full[8], expected_low[4],
                                             led[9], led[8]);
                                errors = errors + 1;
                            end
                        end else begin
                            if ((ja[3:0] !== expected_low[3:0]) ||
                                (ja[7:4] !== expected_high[3:0]) ||
                                (led[8] !== expected_low[4]) ||
                                (led[9] !== expected_high[4])) begin
                                if (errors < 10)
                                    $display("MODE1 ERROR A=%h B=%h Cin=%b exp_sum=%h got_sum=%h exp_carries=%b%b got_carries=%b%b",
                                             sw[7:0], sw[15:8], btnU,
                                             {expected_high[3:0], expected_low[3:0]}, ja,
                                             expected_high[4], expected_low[4],
                                             led[9], led[8]);
                                errors = errors + 1;
                            end
                        end
                    end
                end
            end
        end

        // Verify btnL slows output updates until divided-clock ticks.
        @(negedge clk100);
        sw[7:0] = 8'hFF;
        sw[15:8] = 8'h00;
        btnU = 1'b1;
        btnR = 1'b0;
        btnL = 1'b1;
        expected_full = 9'h100;
        @(jb[0]);
        #1;
        @(jb[0]);
        #1;
        if ((ja !== expected_full[7:0]) || (led[9] !== expected_full[8])) begin
            $display("SCOPE-MODE ERROR expected={%b,%h} actual={%b,%h}",
                     expected_full[8], expected_full[7:0], led[9], ja);
            errors = errors + 1;
        end

        if (errors == 0)
            $display("PASS: SIMD8 top-level passed %0d arithmetic cases and scope-enable check.", tested);
        else
            $display("FAIL: SIMD8 top-level found %0d errors.", errors);
        $finish;
    end
endmodule
