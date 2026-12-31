// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/606
// Based on https://github.com/aionhw/xezim/issues/656


/*
:name: define_formals_on_several_lines
:description: the formal argument list of a macro definition may span lines without backslashes
:tags: 22.5.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
`define DECLARE(tag,
                width) \
  `ifdef USE_WIDTH \
    logic [width-1:0] sig_``tag; \
  `else \
    logic sig_``tag; \
  `endif

`define USE_WIDTH

module top;
  `DECLARE(a, 5)

  initial $display(":assert: (%0d == 5)", $bits(sig_a));
endmodule
