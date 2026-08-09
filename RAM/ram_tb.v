//====================================================
// Testbench for 16 x 8 RAM
// File: ram_tb.v
//====================================================

`timescale 1ns/1ps

module ram_tb;

    reg        clk;
    reg        we;
    reg [3:0]  addr;
    reg [7:0]  din;

    wire [7:0] dout;

    integer errors;

    // Instantiate RAM
    ram DUT (
        .clk(clk),
        .we(we),
        .addr(addr),
        .din(din),
        .dout(dout)
    );

    // Clock generation
    always #5 clk = ~clk;

    // Write task
    task write_data;
        input [3:0] address;
        input [7:0] data;

        begin
            @(negedge clk);

            we   = 1'b1;
            addr = address;
            din  = data;

            @(posedge clk);
            #1;

            $display("WRITE: Address=%h Data=%h", address, data);
        end
    endtask

    // Read and check task
    task read_check;
        input [3:0] address;
        input [7:0] expected;

        begin
            @(negedge clk);

            we   = 1'b0;
            addr = address;

            #1;

            if (dout !== expected) begin

                $display("FAIL: Address=%h Expected=%h Actual=%h",
                         address, expected, dout);

                errors = errors + 1;

            end
            else begin

                $display("PASS: Address=%h Expected=%h Actual=%h",
                         address, expected, dout);

            end
        end
    endtask

    initial begin

        errors = 0;

        clk  = 1'b0;
        we   = 1'b0;
        addr = 4'b0000;
        din  = 8'h00;

        // Generate waveform
        $dumpfile("ram.vcd");
        $dumpvars(0, ram_tb);

        $display("========================================");
        $display("          16 x 8 RAM TESTBENCH");
        $display("========================================");

        //================================================
        // Write data
        //================================================

        write_data(4'h0, 8'hA5);
        write_data(4'h1, 8'h3C);
        write_data(4'h2, 8'h7E);
        write_data(4'h3, 8'h19);

        write_data(4'h4, 8'hD2);
        write_data(4'h5, 8'h4B);
        write_data(4'h6, 8'hF0);
        write_data(4'h7, 8'h86);

        //================================================
        // Read and verify data
        //================================================

        read_check(4'h0, 8'hA5);
        read_check(4'h1, 8'h3C);
        read_check(4'h2, 8'h7E);
        read_check(4'h3, 8'h19);

        read_check(4'h4, 8'hD2);
        read_check(4'h5, 8'h4B);
        read_check(4'h6, 8'hF0);
        read_check(4'h7, 8'h86);

        //================================================
        // Overwrite one location
        //================================================

        write_data(4'h0, 8'h55);

        // Verify new data
        read_check(4'h0, 8'h55);

        //================================================
        // Final result
        //================================================

        $display("========================================");

        if (errors == 0)
            $display("ALL TEST CASES PASSED!");
        else
            $display("TEST FAILED: %0d ERROR(S)", errors);

        $display("========================================");

        $finish;

    end

endmodule