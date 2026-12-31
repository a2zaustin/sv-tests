// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2126


/*
:name: display_null_argument
:description: a null argument displays a single space
:tags: 21.2
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  initial begin
    $display(":assert: ('a", , "b' == 'a b')");
    $display(":assert: (len('", , , "') == 2)");
  end
endmodule
