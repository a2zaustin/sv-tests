// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/3149


/*
:name: sformat_targets
:description: integral and unpacked byte array targets of $sformat and $swrite
:tags: 21.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  logic [31:0] v;
  byte b [0:4];

  initial begin
    // Right justified, as in an assignment of a string literal
    $sformat(v, "%s", "AB");
    $display(":assert: ('%h' == '00004142')", v);

    // Left justified, filled with zeros
    foreach (b[i]) b[i] = 8'h2e;
    $swrite(b, "hi");
    $display(":assert: ('%h%h%h%h%h' == '6869000000')", b[0], b[1], b[2], b[3], b[4]);
  end
endmodule
