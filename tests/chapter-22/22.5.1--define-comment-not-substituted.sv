// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Adapted from Verilator (https://github.com/verilator/verilator), test_regress/t/t_preproc.v
// Placed in the public domain by its author, CC0-1.0


/*
:name: define_comment_not_substituted
:description: a one-line comment after the macro text is not part of the substituted text
:tags: 22.5.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
`define WIDTH 8  // number of bits

module top;
  logic [`WIDTH-1:0] v;

  initial $display(":assert: (%0d == 8)", $bits(v));
endmodule
