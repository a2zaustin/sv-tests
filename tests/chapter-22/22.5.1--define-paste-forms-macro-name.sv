// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/69
// Based on https://github.com/aionhw/xezim-core/issues/102


/*
:name: define_paste_forms_macro_name
:description: a token paste can build the name of the macro to use, with or without arguments
:tags: 22.5.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
`define LIMIT_LOW 42
`define LIMIT(x) `LIMIT_``x
`define OP_add(a, b) ((a) + (b))
`define OP_sub(a, b) ((a) - (b))
`define APPLY(op, a, b) `OP_``op``(a, b)

module top;
  initial begin
    $display(":assert: (%0d == 42)", `LIMIT(LOW));
    $display(":assert: (%0d == 10)", `APPLY(add, 7, 3));
    $display(":assert: (%0d == 4)", `APPLY(sub, 7, 3));
  end
endmodule
