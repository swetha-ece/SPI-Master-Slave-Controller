module spi_master (
    input wire clk,
    input wire rst,
    input wire start,
    input wire [7:0] data_in,
    output reg mosi,
    output reg sclk,
    output reg cs,
    output reg done
);

reg [7:0] shift_reg;
reg [3:0] bit_count;
reg busy;

always @(posedge clk or posedge rst) begin
    if (rst) begin
        shift_reg <= 0;
        bit_count <= 0;
        sclk <= 0;
        mosi <= 0;
        cs <= 1;
        done <= 0;
        busy <= 0;
    end
    else begin
        done <= 0;

        if (start && !busy) begin
            shift_reg <= data_in;
            bit_count <= 0;
            cs <= 0;
            busy <= 1;
        end
        else if (busy) begin
            sclk <= ~sclk;

            if (!sclk) begin
                mosi <= shift_reg[7];
                shift_reg <= {shift_reg[6:0], 1'b0};
                bit_count <= bit_count + 1;

                if (bit_count == 7) begin
                    busy <= 0;
                    cs <= 1;
                    done <= 1;
                end
            end
        end
    end
end

endmodule
