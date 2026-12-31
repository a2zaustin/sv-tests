// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1533
// Based on https://github.com/aionhw/xezim/issues/2942


/*
:name: variable_initializer_no_event
:description: a variable declaration assignment takes effect before processes start and causes no event
:tags: 6.8
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  function automatic logic one ();
    return 1'b1;
  endfunction

  logic a = 1'b1;
  logic b = one();
  bit c = one();
  int woken;

  always @(a) woken++;
  always @(posedge b) woken++;
  always @(c) woken++;

  initial begin
    #1;
    $display(":assert: ('%b%b%b' == '111')", a, b, c);
    $display(":assert: (%0d == 0)", woken);
    a = 1'b0;
    #1;
    $display(":assert: (%0d == 1)", woken);
  end
endmodule
