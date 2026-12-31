// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/459


/*
:name: celldefine_in_block
:description: celldefine and endcelldefine may appear anywhere, also around the last statement of a block
:tags: 22.10
*/
module top (input logic a, output logic y);
  always_comb begin
    y = 1'b0;
    if (a) begin
`celldefine
      y = 1'b1;
`endcelldefine
    end
  end
endmodule
