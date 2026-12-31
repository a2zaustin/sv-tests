// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/515


/*
:name: random_18_12_failure_keeps_values
:description: a failed std::randomize() leaves all of its variables unchanged
:tags: 18.12
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  int t;
  int a[4];
  int ok, bad;

  initial begin
    t = 42;
    foreach (a[i]) a[i] = i;
    ok = std::randomize(t, a) with {
      t == 100;
      foreach (a[i]) a[i] inside {[20:60]};
      a.sum() == 1000;
    };
    foreach (a[i]) if (a[i] != i) bad++;
    $display(":assert: (%0d == 0)", ok);
    $display(":assert: (%0d == 42)", t);
    $display(":assert: (%0d == 0)", bad);
  end
endmodule
