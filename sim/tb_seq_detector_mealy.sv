`timescale 1ns/1ps
module tb_MahmutEren_Kepez;

    logic clk;
    logic rst;
    logic X;
    logic Z;

    logic [31:0] seq;
    integer i;

    // DUT
    MahmutEren_Kepez dut (
        .clk(clk),
        .rst(rst),
        .X(X),
        .Z(Z)
    );

    // Clock: 10ns period
    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        rst = 1;
        X   = 1;
        #12;

        // Apply reset (active low)
        rst = 0;
        #10;
        rst = 1;

        // Test sequence
        seq = 32'b1_0_0_0_1_0_0_1_0_0_0_0_1_1_0_0_1_0_0_0_1_1_1_0_0_0_0_1_0_1_0;

        $display("Time\tclk\tX\tZ");

        for (i = 31; i >= 0; i = i - 1) begin
            X = seq[i];
            @(posedge clk);
            #1;
            $display("%0t\t%b\t%b\t%b", $time, clk, X, Z);
        end

        // Extra pattern
        X = 1'b1;
        @(posedge clk);
        X = 0; @(posedge clk);
        X = 0; @(posedge clk);
        X = 0; @(posedge clk);
        X = 0; @(posedge clk);

        #500;
        $finish;
    end
endmodule