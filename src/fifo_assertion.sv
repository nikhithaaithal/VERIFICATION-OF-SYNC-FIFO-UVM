module fifo_asssertion(
  input bit clk,
  input logic rst,
  input logic rd_cs,
  input logic wr_cs,
  input logic rd_en,
  input logic wr_en,
  input logic full,
  input logic empty,
  input logic [8:0] status_cnt
);
/*
property p1;
  @(posedge clk)
  rst |=> (empty && !full);
endproperty

assert property(p1)
  $display("PASS: FIFO reset behavior");
else
  $error("FAIL: FIFO reset behavior");
  
property p2;
  @(posedge clk) disable iff (rst)
  (full && wr_cs && wr_en) |=> full;
endproperty

assert property(p2)
  $display("PASS: FIFO remains FULL when write is attempted while FULL");
else
  $error("FAIL: FIFO FULL condition was not maintained");

property p3;
  @(posedge clk) disable iff (rst)
  (empty && rd_cs && rd_en) |=> empty;
endproperty

assert property(p3)
  $display("PASS: FIFO remains EMPTY when read is attempted while EMPTY");
else
  $error("FAIL: FIFO EMPTY condition was not maintained");
  */
property p4;
  @(posedge clk) disable iff (rst)
  !(full && empty);
endproperty

assert property(p4)
  $display("PASS: FULL and EMPTY flags are mutually exclusive");
else
  $error("FAIL: FULL and EMPTY asserted simultaneously");

endmodule
