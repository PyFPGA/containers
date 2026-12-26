module formal (
  input            clk,
  input            rst,
  output reg [3:0] count
);

  initial count = 0;

  always @(posedge clk) begin
    if (rst || count == 9) count <= 0;
    else                   count <= count + 1;
  end

  always @(posedge clk) assert (count <= 9);

endmodule
