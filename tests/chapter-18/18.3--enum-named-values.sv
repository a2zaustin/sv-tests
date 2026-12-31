// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/690
// Based on https://github.com/aionhw/xezim/issues/2672


/*
:name: random_18_3_enum_named_values
:description: random enum variables and array elements only take named values
:tags: 18.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
typedef enum bit [2:0] {IDLE = 0, READ = 1, WRITE = 2, FLUSH = 5} op_t;

class above;
  rand op_t op;
  rand op_t d[];
  constraint c { op > WRITE; d.size() == 4; foreach (d[i]) d[i] > WRITE; }
endclass

class unnamed;
  rand op_t op;
  constraint c { op == 3; }
endclass

module top;
  above a = new;
  unnamed u = new;
  int ok_a, ok_u, bad;

  initial begin
    ok_a = a.randomize();
    foreach (a.d[i]) if (a.d[i] != FLUSH) bad++;
    ok_u = u.randomize();
    // FLUSH is the only named value above WRITE
    $display(":assert: (%0d == 1)", ok_a);
    $display(":assert: (%0d == 5)", a.op);
    $display(":assert: (%0d == 4)", a.d.size());
    $display(":assert: (%0d == 0)", bad);
    // 3 is not a named value, so there is no solution
    $display(":assert: (%0d == 0)", ok_u);
  end
endmodule
