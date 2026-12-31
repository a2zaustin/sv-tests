// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1804
// Based on https://github.com/aionhw/xezim/issues/1153
// Based on https://github.com/aionhw/xezim/issues/1638


/*
:name: default_initial_values
:description: default initial values of variables, elements and members by data type
:tags: 6.8
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  typedef bit [3:0] nibble_t;
  typedef enum nibble_t {P = 3, Q = 4} two_state_e;
  typedef enum logic [1:0] {R, S} four_state_e;
  typedef struct { int n; logic [3:0] v; string s; real r; } rec_t;
  class item; endclass

  rec_t a [2];
  two_state_e e2;
  four_state_e e4;
  item handle;
  chandle ch;
  integer i;
  real r [2];
  var [2:0] implicit_logic;

  initial begin
    $display(":assert: (%0d == 0)", a[1].n);
    $display(":assert: ('%b' == 'xxxx')", a[1].v);
    $display(":assert: (%0d == 0)", a[1].s.len());
    $display(":assert: (%f == 0.0)", a[1].r);
    $display(":assert: ('%b' == '0000')", e2);
    $display(":assert: ('%b' == 'xx')", e4);
    $display(":assert: (%0d == 1)", handle == null);
    $display(":assert: (%0d == 1)", ch == null);
    $display(":assert: (%0d == 1)", i === 32'bx);
    // the element is a real, so the division is not an integer division
    $display(":assert: (%f == 0.5)", 1 / (r[0] + 2));
    $display(":assert: ('%b' == 'xxx')", implicit_logic);
  end
endmodule
