// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/628


/*
:name: formfeed
:description: a formfeed separates tokens like any other white space
:tags: 5.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  logic[3:0]	v;

  initial begin
    v=4'd9;
    $display(":assert: (%0d == 9)", v);
  end
endmodule
