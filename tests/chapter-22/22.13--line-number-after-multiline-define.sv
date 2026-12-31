// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Adapted from Verilator (https://github.com/verilator/verilator), test_regress/t/t_preproc_def09.v
// Placed in the public domain by its author, CC0-1.0


/*
:name: line_number_after_multiline_define
:description: __LINE__ counts the physical lines of a multiline macro definition
:tags: 22.13
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  int before_define, after_define;

  initial begin
    before_define = `__LINE__;
`define THREE 1 + \
  1 + \
  1
    after_define = `__LINE__;
    $display(":assert: (%0d == 4)", after_define - before_define);
    $display(":assert: (%0d == 3)", `THREE);
  end
endmodule
