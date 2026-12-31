// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/976
// Based on https://github.com/aionhw/xezim/issues/1890
// Based on https://github.com/aionhw/xezim/issues/3219


/*
:name: random_18_3_satisfiable_relations
:description: randomize() finds the solution of satisfiable arithmetic, bitwise and shift relations
:tags: 18.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
class rotate;
  rand bit [31:0] a, b;
  constraint c { b == ((a << 8) | (a >> 24)); b == 32'h3456_7812; }
endclass

class complement;
  rand bit [63:0] a, b;
  constraint c { (a | b) == 64'hFFFF_FFFF_FFFF_FFFF; (a & b) == 0; }
endclass

class masked;
  rand bit [63:0] a, b;
  constraint c {
    a == 64'hFFFF_FFFF;
    (b & ~a) == 0;
    (b & a & 64'h7FFF_FFFE) == (a & 64'h7FFF_FFFE);
  }
endclass

class wide;
  rand bit [127:0] a;
  constraint c { (a >> 100) == 5; a[99:0] == 100'd1; }
endclass

class power_of_two;
  rand int n;
  constraint c { n inside {[300:600]}; (n & (n - 1)) == 0; }
endclass

class multiple;
  rand int a[4];
  constraint c { foreach (a[i]) { a[i] inside {[-40:-17]}; a[i] % 16 == 0; } }
endclass

module top;
  rotate r = new;
  complement c = new;
  masked m = new;
  wide w = new;
  power_of_two p = new;
  multiple t = new;
  int ok, bad;

  initial begin
    ok = r.randomize();
    $display(":assert: (%0d == 1)", ok);
    $display(":assert: ('%h' == '12345678')", r.a);

    ok = c.randomize();
    $display(":assert: (%0d == 1)", ok);
    $display(":assert: (%0d == 1)", c.b == ~c.a);

    // only bits 0 and 31 of b are free
    ok = m.randomize();
    $display(":assert: (%0d == 1)", ok);
    $display(":assert: ('%h' == '00000000ffffffff')", m.b | 64'h8000_0001);

    ok = w.randomize();
    $display(":assert: (%0d == 1)", ok);
    $display(":assert: (%0d == 1)", w.a == {28'd5, 100'd1});

    ok = p.randomize();
    $display(":assert: (%0d == 1)", ok);
    $display(":assert: (%0d == 512)", p.n);

    ok = t.randomize();
    foreach (t.a[i]) if (t.a[i] != -32) bad++;
    $display(":assert: (%0d == 1)", ok);
    $display(":assert: (%0d == 0)", bad);
  end
endmodule
