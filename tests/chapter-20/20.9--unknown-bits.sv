// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// SPDX-License-Identifier: Apache-2.0
//
// Adapted from xezim (https://github.com/aionhw/xezim), tests/lrm/sv/c20_util.sv
// Copyright the xezim contributors, Apache-2.0 license, see tests/LICENSE.xezim


/*
:name: bit_vector_functions_unknown_bits
:description: bit vector functions on values with x and z bits
:tags: 20.9
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  logic [7:0] v = 8'b1010_xz01;

  initial begin
    $display(":assert: (%0d == 3)", $countbits(v, '1));
    $display(":assert: (%0d == 3)", $countbits(v, '0));
    $display(":assert: (%0d == 2)", $countbits(v, 'x, 'z));
    // Only the least significant bit of a control argument counts,
    // and a repeated control value has no effect.
    $display(":assert: (%0d == 3)", $countbits(v, 2'b10, 1'b0));
    $display(":assert: (%0d == 3)", $countones(v));
    $display(":assert: (%0d == 1)", $onehot(8'bxxzz_0100));
    $display(":assert: (%0d == 1)", $onehot0(8'bxxxx_xxxx));
    $display(":assert: (%0d == 0)", $onehot(8'bxxxx_xxxx));
  end
endmodule
