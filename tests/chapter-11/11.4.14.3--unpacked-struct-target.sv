// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2637
// Based on https://github.com/aionhw/xezim/issues/2803
// Based on https://github.com/aionhw/xezim/issues/2804


/*
:name: stream_unpacked_struct_target
:description: streams unpacked into structures, arrays of structures and class properties
:tags: 11.4.14.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  typedef struct { byte a; byte b; } pair_t;
  class box;
    pair_t p;
  endclass
  pair_t s;
  pair_t arr[2];
  pair_t q[$];
  box c = new;
  bit [15:0] v = 16'h5678;
  bit [31:0] w = 32'ha1b2c3d4;

  initial begin
    {>> {s}} = v;
    $display(":assert: ('%h %h' == '56 78')", s.a, s.b);
    s = {<< 8 {v}};
    $display(":assert: ('%h %h' == '78 56')", s.a, s.b);
    {>> {arr}} = w;
    $display(":assert: ('%h%h %h%h' == 'a1b2 c3d4')", arr[0].a, arr[0].b, arr[1].a, arr[1].b);
    q = {>> {w}};
    $display(":assert: (%0d == 2)", q.size());
    $display(":assert: ('%h%h %h%h' == 'a1b2 c3d4')", q[0].a, q[0].b, q[1].a, q[1].b);
    {>> {c.p}} = v;
    $display(":assert: ('%h %h' == '56 78')", c.p.a, c.p.b);
  end
endmodule
