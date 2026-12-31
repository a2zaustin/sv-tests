// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/827
// Based on https://github.com/aionhw/xezim/issues/763
// Based on https://github.com/aionhw/xezim/issues/1638


/*
:name: size_cast
:description: a size cast sets the width and passes the signedness through
:tags: 6.24.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module child #(parameter int W = 9) (input logic [7:0] a, output int sum, output int paren_sum);
  localparam int NEG = W'(-4'sd1);
  assign sum = W'(a) + 8'd1;
  assign paren_sum = ((W)'(a) + 8'd1) > 8'hff;

  function automatic bit [3:0] cut ();
    return W'(12'h205);
  endfunction
  localparam bit [3:0] CUT = cut();

  initial begin
    $display(":assert: (%0d == -1)", NEG);
    $display(":assert: (%0d == 5)", CUT);
  end
endmodule

module top;
  logic [7:0] a = 8'hff;
  logic signed [3:0] s = 4'bx000;
  logic [7:0] ext;
  int sum, paren_sum;
  child u (.a(a), .sum(sum), .paren_sum(paren_sum));

  initial begin
    ext = 8'(s);
    #1;
    $display(":assert: (%0d == 256)", sum);
    $display(":assert: (%0d == 1)", paren_sum);
    $display(":assert: ('%b' == 'xxxxx000')", ext);
  end
endmodule
