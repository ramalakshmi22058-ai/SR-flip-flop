`timescale 1ns/1ps

module tb_sr_flip_flop;

    reg clk;
    reg rst;
    reg s;
    reg r;

    wire q;
    wire q_bar;

    // Device Under Test
    sr_flip_flop dut (
        .clk(clk),
        .rst(rst),
        .s(s),
        .r(r),
        .q(q),
        .q_bar(q_bar)
    );

    // Clock generation
    initial begin
        clk = 1'b0;
        forever #5 clk = ~clk;
    end

    // Waveform generation
    initial begin
        $dumpfile("sr_flip_flop.vcd");
        $dumpvars(0, tb_sr_flip_flop);
    end

    // Test sequence
    initial begin

        $display("==========================================");
        $display("          SR FLIP-FLOP TEST");
        $display("==========================================");

        $display("Time\tS R\tQ Qbar");
        $display("------------------------------------------");

        // Initial reset
        rst = 1'b1;
        s = 1'b0;
        r = 1'b0;

        @(posedge clk);
        #1;

        $display(
            "%0t\t%b %b\t%b %b",
            $time, s, r, q, q_bar
        );

        // Release reset
        rst = 1'b0;

        // SET: S=1, R=0
        s = 1'b1;
        r = 1'b0;

        @(posedge clk);
        #1;

        $display(
            "%0t\t%b %b\t%b %b",
            $time, s, r, q, q_bar
        );

        // HOLD: S=0, R=0
        s = 1'b0;
        r = 1'b0;

        @(posedge clk);
        #1;

        $display(
            "%0t\t%b %b\t%b %b",
            $time, s, r, q, q_bar
        );

        // RESET: S=0, R=1
        s = 1'b0;
        r = 1'b1;

        @(posedge clk);
        #1;

        $display(
            "%0t\t%b %b\t%b %b",
            $time, s, r, q, q_bar
        );

        // HOLD after reset
        s = 1'b0;
        r = 1'b0;

        @(posedge clk);
        #1;

        $display(
            "%0t\t%b %b\t%b %b",
            $time, s, r, q, q_bar
        );

        // SET again
        s = 1'b1;
        r = 1'b0;

        @(posedge clk);
        #1;

        $display(
            "%0t\t%b %b\t%b %b",
            $time, s, r, q, q_bar
        );

        // INVALID: S=1, R=1
        s = 1'b1;
        r = 1'b1;

        @(posedge clk);
        #1;

        $display(
            "%0t\t%b %b\t%b %b",
            $time, s, r, q, q_bar
        );

        $display("------------------------------------------");
        $display("Simulation completed successfully.");
        $display("==========================================");

        $finish;

    end

endmodule