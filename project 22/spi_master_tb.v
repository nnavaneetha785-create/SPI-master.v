`timescale 1ns/1ps

module spi_master_tb;

    parameter DATA_WIDTH = 8;

    reg clk;
    reg reset;
    reg start;
    reg [DATA_WIDTH-1:0] data_in;

    wire sclk;
    wire mosi;
    wire cs;
    wire busy;
    wire done;

    spi_master #(
        .DATA_WIDTH(DATA_WIDTH)
    ) uut (
        .clk(clk),
        .reset(reset),
        .start(start),
        .data_in(data_in),
        .sclk(sclk),
        .mosi(mosi),
        .cs(cs),
        .busy(busy),
        .done(done)
    );

    // Clock generation
    always #5 clk = ~clk;

    initial begin

        clk     = 0;
        reset   = 1;
        start   = 0;
        data_in = 8'b00000000;

        #20;
        reset = 0;

        // Send 8'b10101010
        #10;
        data_in = 8'b10101010;
        start = 1;

        #10;
        start = 0;

        wait(done);

        #20;

        // Send another byte
        data_in = 8'b11001100;
        start = 1;

        #10;
        start = 0;

        wait(done);

        #20;

        $finish;
    end

    initial begin
        $monitor(
            "Time=%0t | CS=%b | SCLK=%b | MOSI=%b | BUSY=%b | DONE=%b | DATA=%b",
            $time, cs, sclk, mosi, busy, done, data_in
        );
    end

endmodule