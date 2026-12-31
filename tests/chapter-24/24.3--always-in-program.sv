// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/658


/*
:name: always_in_program
:description: always procedure in a program
:tags: 24.3
:should_fail_because: a program shall not contain always procedures
:unsynthesizable: 1
*/
program test(input logic clk);
  int n = 0;
  always @(posedge clk) n = n + 1;
endprogram

module top;
  logic clk;
  test t(clk);
endmodule
