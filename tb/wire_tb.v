`timescale 1ns/1ps

module tb_wire;

  logic in;
  logic out;

  // DUT
  wire_module dut (
    .in (in),
    .out(out)
  );

  // dump wave
  initial begin
    $dumpfile("wire_wave.vcd");
    $dumpvars(0, tb_wire);
  end

  initial begin
    $display("== tb_wire start ==");

    in = 1'b0; #5;
    assert (out === in)
      else $fatal(1, "Mismatch: in=%b out=%b at t=%0t", in, out, $time);

    in = 1'b1; #5;
    assert (out === in)
      else $fatal(1, "Mismatch: in=%b out=%b at t=%0t", in, out, $time);

    in = 1'b0; #5;
    assert (out === in)
      else $fatal(1, "Mismatch: in=%b out=%b at t=%0t", in, out, $time);

    $display("PASS");
    $finish;
  end

endmodule