// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Adapted from Verilator (https://github.com/verilator/verilator), test_regress/t/t_randcase.v
// Placed in the public domain by its author, CC0-1.0


/*
:name: random_18_16_weight_width
:description: randcase weights are self-determined expressions
:tags: 18.16
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  bit [7:0] a = 200, b = 56;
  int wrapped, other;

  initial begin
    repeat (20) begin
      // the first weight is an 8-bit sum that wraps to 0
      randcase
        a + b: wrapped++;
        1: other++;
      endcase
    end
    $display(":assert: (%0d == 0)", wrapped);
    $display(":assert: (%0d == 20)", other);
  end
endmodule
