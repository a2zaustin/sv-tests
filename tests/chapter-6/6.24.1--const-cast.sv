// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/860


/*
:name: const_cast
:description: a const cast keeps the value of its operand
:tags: 6.24.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  int i = 4;
  int y;

  initial begin
    y = const'(i) + 1;
    $display(":assert: (%0d == 5)", y);
  end
endmodule
