// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1638


/*
:name: string_nul_and_empty
:description: nul characters are dropped from strings and an empty literal is one nul byte in an integral concatenation
:tags: 6.16
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  string s;
  string t;
  string empty;
  logic [15:0] v;
  int n = 3;

  initial begin
    s = "hello\0world";
    $display(":assert: (%0d == 10)", s.len());
    $display(":assert: ('%s' == 'helloworld')", s);
    s[1] = "\0";
    $display(":assert: ('%s' == 'helloworld')", s);
    v = {"H", ""};
    $display(":assert: ('%h' == '4800')", v);
    t = {"H", ""};
    $display(":assert: (%0d == 1)", t.len());
    t = {n{empty, "ab"}};
    $display(":assert: ('%s' == 'ababab')", t);
  end
endmodule
