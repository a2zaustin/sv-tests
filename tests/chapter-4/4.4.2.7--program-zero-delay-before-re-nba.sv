// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2205


/*
:name: program_zero_delay_before_re_nba
:description: a #0 delay in a program resumes before the nonblocking updates of the program
:tags: 4.4.2.7
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
program tester;
  int x = 0;
  int early, late;

  initial begin
    x <= 1;
    #0 early = x;
    #1 late = x;
    $display(":assert: (%0d == 0)", early);
    $display(":assert: (%0d == 1)", late);
  end
endprogram

module top;
  tester u ();
endmodule
