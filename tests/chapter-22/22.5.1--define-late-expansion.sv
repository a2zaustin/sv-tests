// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Adapted from Verilator (https://github.com/verilator/verilator), test_regress/t/t_pp_dupdef.v
// Placed in the public domain by its author, CC0-1.0


/*
:name: define_late_expansion
:description: a macro used in the text of another macro is expanded with the definition in effect at the usage
:tags: 22.5.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
`define INNER 1
`define OUTER (`INNER + 10)

module top;
  int first, second;

  initial begin
    first = `OUTER;
`define INNER 2
    second = `OUTER;
    $display(":assert: (%0d == 11)", first);
    $display(":assert: (%0d == 12)", second);
  end
endmodule
