// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/360


/*
:name: string_literal_relational
:description: string literals compare as unsigned integral values, not as text, in a relational expression
:tags: 5.9
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  string a, b;

  initial begin
    a = "z";
    b = "aa";
    $display(":assert: (%0d == 1)", "z" < "aa");
    $display(":assert: (%0d == 0)", a < b);
  end
endmodule
