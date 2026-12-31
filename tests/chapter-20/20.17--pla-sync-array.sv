// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2700


/*
:name: pla_sync_array
:description: synchronous logic arrays are evaluated at the call
:tags: 20.17
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  logic [1:4] a;
  logic [1:2] y_and, y_nand, y_or, y_nor;
  logic [1:4] mem [1:2];

  initial begin
    mem[1] = 4'b1100; // uses a[1] and a[2]
    mem[2] = 4'b0011; // uses a[3] and a[4]
    a = 4'b1101;
    $sync$and$array(mem, a, y_and);
    $sync$nand$array(mem, a, y_nand);
    a = 4'b0100;
    $sync$or$array(mem, a, y_or);
    $sync$nor$array(mem, a, y_nor);
    #1;
    // No call, so the outputs keep their values.
    a = 4'b1111;
    #1;
    $display(":assert: ('%b' == '10')", y_and);
    $display(":assert: ('%b' == '01')", y_nand);
    $display(":assert: ('%b' == '10')", y_or);
    $display(":assert: ('%b' == '01')", y_nor);
  end
endmodule
