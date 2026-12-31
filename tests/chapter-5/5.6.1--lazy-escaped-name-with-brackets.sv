// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/lazyverilog/LazyVerilog/issues/118


/*
:name: lazy_escaped_name_with_brackets
:description: an escaped identifier spelled like a bit-select is a separate variable
:tags: 5.6.1
:type: simulation elaboration parsing
*/
module top;
  logic [1:0] data;
  logic \data[0] ;

  initial begin
    data = 2'b00;
    \data[0] = 1'b1;
    $display(":assert: (%0d == 0)", data);
    $display(":assert: (%0d == 1)", \data[0] );
  end
endmodule
