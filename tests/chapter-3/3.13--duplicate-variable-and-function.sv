// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/775


/*
:name: duplicate_variable_and_function
:description: a variable and a function of one name in a module
:should_fail_because: the variable and the function are in the same module name space
:tags: 3.13
*/
module top;
  int a;
  function int a();
    return 1;
  endfunction
endmodule
