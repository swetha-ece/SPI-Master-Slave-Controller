module testbench;

reg clk, rst, start;
reg [7:0] data_in;

wire mosi, sclk, cs, done;

spi_master uut (
    .clk(clk),
    .rst(rst),
    .start(start),
    .data_in(data_in),
    .mosi(mosi),
    .sclk(sclk),
    .cs(cs),
    .done(done)
);

always #5 clk = ~clk;

initial begin
    clk = 0;
    rst = 1;
    start = 0;
    data_in = 8'b10101010;

    #10 rst = 0;
    #10 start = 1;
    #10 start = 0;

    wait(done == 1);

    $display("--------------------------------");
    $display("SPI Simulation Completed");
    $display("Transmitted Data: %b", data_in);
    $display("Done Signal: %b", done);
    $display("--------------------------------");

    #10;
    $finish;
end

initial begin
    #500;
    $display("ERROR: Simulation Timeout");
    $finish;
end

endmodule
