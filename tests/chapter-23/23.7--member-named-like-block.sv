// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/527
// Based on https://github.com/aionhw/xezim/issues/3134


/*
:name: struct_member_named_like_block
:description: struct member select with the names of a block and an enum member elsewhere
:tags: 23.7
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
typedef struct packed {
  logic valid;
  logic [5:0] cause;
} exc_t;

typedef struct packed {
  logic CMD;
  exc_t exception;
} resp_t;

module other;
  typedef enum logic [2:0] {NONE, IDX, CMD} cmd_t;
  cmd_t c = CMD;
  initial begin : exception
  end
endmodule

module top;
  resp_t r;

  other u();

  initial begin
    r = '0;
    r.exception.valid = 1'b1;
    r.exception.cause = 6'd2;
    #1;
    $display(":assert: (%0d == 0)", r.CMD);
    $display(":assert: (%0d == 1)", r.exception.valid);
    $display(":assert: (%0d == 2)", r.exception.cause);
    $display(":assert: ('%b' == '01000010')", r);
  end
endmodule
