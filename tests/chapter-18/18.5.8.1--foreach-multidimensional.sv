// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/519


/*
:name: random_18_5_8_1_foreach_multidimensional
:description: foreach constraints over multidimensional arrays, also with an omitted loop variable
:tags: 18.5.8.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
class item;
  rand int m[2][3];
  rand int p[2][2][2];
  constraint c_m { foreach (m[i, j]) m[i][j] == i * 10 + j; }
  constraint c_p {
    foreach (p[i, , k]) {
      p[i][0][k] == 5;
      p[i][1][k] == i * 10 + k;
    }
  }
endclass

module top;
  item o = new;
  int ok, bad;

  initial begin
    ok = o.randomize();
    foreach (o.m[i, j]) if (o.m[i][j] != i * 10 + j) bad++;
    foreach (o.p[i, j, k]) if (o.p[i][j][k] != (j == 0 ? 5 : i * 10 + k)) bad++;
    $display(":assert: (%0d == 1)", ok);
    $display(":assert: (%0d == 0)", bad);
  end
endmodule
