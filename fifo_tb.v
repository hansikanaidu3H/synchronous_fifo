module fifo_tb;

    logic clk, reset;
    logic write_en, read_en;
    logic [7:0] data_in;
    logic [7:0] data_out;
    logic full, empty;

    fifo dut (
        .clk(clk),
        .reset(reset),
        .write_en(write_en),
        .read_en(read_en),
        .data_in(data_in),
        .data_out(data_out),
        .full(full),
        .empty(empty)
    );

    always #5 clk = ~clk;

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, fifo_tb);

        clk = 0;
        reset = 1;
        write_en = 0;
        read_en = 0;
        data_in = 0;

        #10 reset = 0;

        // Write
        write_en = 1;
        data_in = 8'hA1; #10;
        data_in = 8'hB2; #10;
        data_in = 8'hC3; #10;
        write_en = 0;

        // Read
        read_en = 1;
        #30;
        read_en = 0;

        #20 $finish;
    end

endmodule
