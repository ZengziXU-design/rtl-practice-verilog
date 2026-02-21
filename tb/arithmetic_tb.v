`timescale 1ns/1ps

module tb;

  localparam int N = 32;

  logic [N-1:0] a, b;
  logic         cin;
  logic [N-1:0] sum;
  logic         cout;

  // DUT
  N_bit_full_adder #(.N_bit(N)) dut (
    .a   (a),
    .b   (b),
    .sum (sum),
    .cin (cin),
    .cout(cout)
  );

  // golden check
  task automatic check(input logic [N-1:0] aa,
                       input logic [N-1:0] bb,
                       input logic         cc);
    logic [N:0] exp;
    begin
      a = aa; b = bb; cin = cc;
      #1;
      exp = {1'b0, aa} + {1'b0, bb} + cc;
      if ({cout, sum} !== exp) begin
        $display("FAIL a=%h b=%h cin=%0b | got cout=%0b sum=%h | exp=%h",
                 aa, bb, cc, cout, sum, exp);
        $fatal(1);
      end
    end
  endtask


  initial begin
    $dumpfile("arithmetic-wave.vcd");
    $dumpvars(0, tb);
    end

  initial begin
    $display("=== TB start (N=32) ===");

    check(32'h0000_0000, 32'h0000_0000, 1'b0);
    check(32'h0000_0000, 32'h0000_0000, 1'b1);
    check(32'hFFFF_FFFF, 32'h0000_0000, 1'b0);
    check(32'hFFFF_FFFF, 32'h0000_0000, 1'b1);
    check(32'hFFFF_FFFF, 32'h0000_0001, 1'b0);
    check(32'h7FFF_FFFF, 32'h0000_0001, 1'b0);
    check(32'h8000_0000, 32'h8000_0000, 1'b0);
    check(32'h1234_5678, 32'h9ABC_DEF0, 1'b0);
    check(32'h1234_5678, 32'h9ABC_DEF0, 1'b1);

    for (int t = 0; t < 500; t++) begin
      check($urandom(), $urandom(), $urandom_range(0,1));
    end

    $display("=== ALL PASSED ===");
    $finish;
  end

endmodule