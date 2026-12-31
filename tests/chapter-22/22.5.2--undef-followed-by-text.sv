// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/619


/*
:name: undef_followed_by_text
:description: text after the macro name on the line of an undef directive is ordinary source text
:tags: 22.5.2
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
`define LIMIT 8
`define ITEM(n) \
  `define CUR n \
  `CUR, \
  `undef CUR

module top;
`undef LIMIT int tail = 5;

  typedef enum {`ITEM(RED) `ITEM(GREEN) BLUE} color_e;

`ifdef LIMIT
  localparam int DEFINED = 1;
`else
  localparam int DEFINED = 0;
`endif

  initial begin
    $display(":assert: (%0d == 5)", tail);
    $display(":assert: (%0d == 0)", DEFINED);
    $display(":assert: (%0d == 0)", RED);
    $display(":assert: (%0d == 1)", GREEN);
    $display(":assert: (%0d == 2)", BLUE);
  end
endmodule
