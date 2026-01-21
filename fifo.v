module fifo (
    input  logic clk,
    input  logic reset,
    input  logic write_en,
    input  logic read_en,
    input  logic [7:0] data_in,
    output logic [7:0] data_out,
    output logic full,
    output logic empty
);

    logic [7:0] mem [0:3];   // FIFO depth = 4
    logic [1:0] wptr, rptr;
    logic [2:0] count;

    assign full  = (count == 4);
    assign empty = (count == 0);

    always_ff @(posedge clk) begin
        if (reset) begin
            wptr <= 0;
            rptr <= 0;
            count <= 0;
        end else begin
            if (write_en && !full) begin
                mem[wptr] <= data_in;
                wptr <= wptr + 1;
                count <= count + 1;
            end
            if (read_en && !empty) begin
                data_out <= mem[rptr];
                rptr <= rptr + 1;
                count <= count - 1;
            end
        end
    end

endmodule
