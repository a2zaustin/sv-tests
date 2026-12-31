// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2027


/*
:name: stream_dynamic_before_fixed
:description: unpacking into a dynamic target followed by fixed-size targets
:tags: 11.4.14.4
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  byte q[$];
  byte d[];
  byte head, tail;
  logic [31:0] w = 32'h11223344;
  logic [39:0] v = 40'h0102030405;

  initial begin
    {>> {q, tail}} = w;
    $display(":assert: (%0d == 3)", q.size());
    $display(":assert: ('%h %h %h' == '11 22 33')", q[0], q[1], q[2]);
    $display(":assert: ('%h' == '44')", tail);
    {>> {head, d, tail}} = v;
    $display(":assert: (%0d == 3)", d.size());
    $display(":assert: ('%h %h %h' == '02 03 04')", d[0], d[1], d[2]);
    $display(":assert: ('%h %h' == '01 05')", head, tail);
  end
endmodule
