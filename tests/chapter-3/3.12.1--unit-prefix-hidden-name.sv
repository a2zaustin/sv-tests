// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/887


/*
:name: unit_prefix_hidden_name
:description: $unit:: reaches a compilation-unit variable hidden by a module variable of the same name
:tags: 3.12.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
int value = 1;

module top;
  int value = 2;

  initial begin
    value = value + 10;
    $unit::value = $unit::value + 100;
    $display(":assert: (%0d == 12)", value);
    $display(":assert: (%0d == 101)", $unit::value);
  end
endmodule
