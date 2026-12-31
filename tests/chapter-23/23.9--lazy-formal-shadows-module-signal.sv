// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/lazyverilog/LazyVerilog/issues/88
// Based on https://github.com/lazyverilog/LazyVerilog/issues/27
// Based on https://github.com/lazyverilog/LazyVerilog/issues/89


/*
:name: lazy_formal_shadows_module_signal
:description: a function formal and a block variable hide the module variable of the same name
:tags: 23.9
:type: simulation elaboration parsing
*/
module top;
  logic [7:0] count;

  function automatic logic [7:0] bump(input logic [7:0] count);
    logic [7:0] tmp;
    tmp = count + 8'd1;
    return tmp;
  endfunction

  function automatic logic [7:0] outer_count();
    return count;
  endfunction

  initial begin
    int in_block;
    count = 8'd100;
    begin : shadow
      int count;
      count = 55;
      in_block = count;
    end
    $display(":assert: (%0d == 5)", bump(8'd4));
    $display(":assert: (%0d == 100)", outer_count());
    $display(":assert: (%0d == 55)", in_block);
    $display(":assert: (%0d == 100)", count);
  end
endmodule
