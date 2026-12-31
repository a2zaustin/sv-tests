// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/776


/*
:name: function_argument_redeclared_invalid
:description: a function variable cannot have the name of an argument from the header
:should_fail_because: the variable has the same name as an argument in the same scope
:tags: 13.4
:type: elaboration
*/
module top;
  function automatic int f(int a);
    int a = 5;
    return a;
  endfunction

  initial $display("%0d", f(3));
endmodule
