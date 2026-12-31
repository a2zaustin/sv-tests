// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Adapted from Verilator (https://github.com/verilator/verilator), test_regress/t/t_var_escape.v
// Placed in the public domain by its author, CC0-1.0


/*
:name: escaped_keyword
:description: a keyword preceded by a backslash is an ordinary identifier
:tags: 5.6.2
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  int \module ;
  int \begin ;

  initial begin
    \module = 3;
    \begin = \module + 4;
    $display(":assert: (%0d == 3)", \module );
    $display(":assert: (%0d == 7)", \begin );
  end
endmodule
