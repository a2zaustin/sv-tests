// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/578


/*
:name: define_arguments_on_next_line
:description: the argument list of a macro usage may start on a later line than the macro name and contain comments
:tags: 22.5.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
`define ADD(a, b) ((a) + (b))

module top;
  int r;

  initial begin
    r = `ADD
        (3, 4);
    $display(":assert: (%0d == 7)", r);
    r = `ADD  // a comment

        ( 5
        , 6
        );
    $display(":assert: (%0d == 11)", r);
  end
endmodule
