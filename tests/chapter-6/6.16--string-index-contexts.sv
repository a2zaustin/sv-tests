// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1829
// Based on https://github.com/aionhw/xezim/issues/1830
// Based on https://github.com/aionhw/xezim/issues/1832


/*
:name: string_index_contexts
:description: indexing a string gives one byte wherever the string is declared
:tags: 6.16
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module child (input string q, output byte c);
  always_comb c = q[1];
endmodule

module top;
  typedef string text_t;
  typedef struct { int k; string name; } rec_t;
  class holder;
    string s = "abc";
    function byte second ();
      return s[1];
    endfunction
  endclass

  function automatic byte pick (string f, int i);
    return f[i];
  endfunction

  string m = "abc";
  text_t alias_var = "abc";
  rec_t recs [2];
  holder h = new;
  byte from_port;
  int sum;

  child u (.q(m), .c(from_port));

  always_comb begin
    sum = 0;
    for (int i = 0; i < 3; i++)
      sum += m[i];
  end

  initial begin
    recs[1].name = "abc";
    #1;
    $display(":assert: (%0d == 98)", m[1]);
    $display(":assert: (%0d == 98)", alias_var[1]);
    $display(":assert: (%0d == 98)", recs[1].name[1]);
    $display(":assert: (%0d == 98)", h.s[1]);
    $display(":assert: (%0d == 98)", h.second());
    $display(":assert: (%0d == 98)", pick(m, 1));
    $display(":assert: (%0d == 98)", from_port);
    $display(":assert: (%0d == 294)", sum);
  end
endmodule
