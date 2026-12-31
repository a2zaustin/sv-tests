// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1742


/*
:name: plaintext_encryption_envelope
:description: the plain text between pragma protect begin and end is ordinary source text
:tags: 34.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  int before_value, inside_value, after_value;

  initial before_value = 1;
`pragma protect begin
  initial inside_value = 2;
`pragma protect end
  initial after_value = 3;

  initial begin
    #1;
    $display(":assert: (%0d == 1)", before_value);
    $display(":assert: (%0d == 2)", inside_value);
    $display(":assert: (%0d == 3)", after_value);
  end
endmodule
