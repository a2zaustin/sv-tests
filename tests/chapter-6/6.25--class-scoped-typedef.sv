// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2532
// Based on https://github.com/aionhw/xezim/issues/1755
// Based on https://github.com/aionhw/xezim/issues/1753


/*
:name: class_scoped_typedef
:description: typedefs of a parameterized class in casts, declarations and other typedefs
:tags: 6.25
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
class vec #(int W = 8);
  typedef logic [W-1:0] word_t;
  typedef struct packed { word_t data; logic valid; } entry_t;
  static function word_t cut (int x);
    return word_t'(x);
  endfunction
endclass

module child #(parameter int N = 2) (output int bits);
  vec#(N)::word_t v;
  assign bits = $bits(v);
endmodule

module top;
  typedef vec#(12) vec12;
  vec12::word_t w;
  int bits;
  child #(.N(20)) u (.bits(bits));

  initial begin
    w = 16'habcd;
    #1;
    $display(":assert: ('%h' == 'bcd')", w);
    $display(":assert: ('%h' == 'd')", vec#(4)::word_t'(16'habcd));
    $display(":assert: (%0d == 5)", $bits(vec#(4)::entry_t));
    $display(":assert: ('%h' == 'cd')", vec#(8)::cut(32'habcd));
    $display(":assert: (%0d == 20)", bits);
  end
endmodule
