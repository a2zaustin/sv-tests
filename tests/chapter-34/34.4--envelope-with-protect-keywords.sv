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
:name: envelope_with_protect_keywords
:description: protect pragma expressions that describe the encryption may precede and share a pragma with begin
:tags: 34.4
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  int value;

`pragma protect author="someone", author_info="somewhere"
`pragma protect encoding=(enctype="base64", line_length=76)
`pragma protect data_method="aes128-cbc", begin
  initial value = 7;
`pragma protect end

  initial begin
    #1;
    $display(":assert: (%0d == 7)", value);
  end
endmodule
