// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/lazyverilog/LazyVerilog/issues/97


/*
:name: lazy_local_named_like_function
:description: a variable inside a function may not have the name of the function
:should_fail_because: the function name already is an implicit variable in the scope of the function
:tags: 13.4.1
*/
module top;
  function automatic logic [7:0] tag(input logic [7:0] a);
    logic [7:0] tag;
    tag = a;
    return tag;
  endfunction
endmodule
