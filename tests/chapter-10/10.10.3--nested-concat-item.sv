// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1544


/*
:name: unpacked_concat_nested_concat_item
:description: nested braces form one vector or string item of an unpacked array concatenation
:tags: 10.10.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  logic [31:0] q[$];
  logic [15:0] hi, lo;
  string sq[$];
  string s = "two";

  initial begin
    hi = 16'h1234;
    lo = 16'h5678;
    q = {q, {hi, lo}};
    q = {q, {lo, hi}};
    $display(":assert: (%0d == 2)", q.size());
    $display(":assert: ('%h %h' == '12345678 56781234')", q[0], q[1]);
    sq = {"one", {"item ", s}};
    $display(":assert: (%0d == 2)", sq.size());
    $display(":assert: ('%s' == 'item two')", sq[1]);
  end
endmodule
