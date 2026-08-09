//====================================================
// 16 x 8 RAM
// File: ram.v
//====================================================

module ram (
    input  wire       clk,
    input  wire       we,
    input  wire [3:0] addr,
    input  wire [7:0] din,
    output wire [7:0] dout
);

    // 16 memory locations, each 8 bits wide
    reg [7:0] memory [0:15];

    // Synchronous write
    always @(posedge clk) begin
        if (we)
            memory[addr] <= din;
    end

    // Asynchronous read
    assign dout = memory[addr];

endmodule