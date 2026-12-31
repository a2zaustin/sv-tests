// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/731
// Based on https://github.com/aionhw/xezim-core/issues/380


/*
:name: genvar_implicit_localparam
:description: the genvar is a localparam in each generate block instance
:tags: 27.4
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  int bits [3];

  for (genvar i = 0; i < 3; i++) begin : b
    localparam int SQ = i * i;
    initial begin
      logic [i:0] v;
      bits[i] = $bits(v);
    end
  end

  initial begin
    #1;
    $display(":assert: ((%0d == 0) and (%0d == 2))", b[0].i, b[2].i);
    $display(":assert: ((%0d == 1) and (%0d == 4))", b[1].SQ, b[2].SQ);
    $display(":assert: ((%0d == 1) and (%0d == 3))", bits[0], bits[2]);
  end
endmodule
