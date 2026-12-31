// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/626


/*
:name: casex_inside_invalid
:description: casex cannot be combined with inside
:should_fail_because: set membership is only allowed with the case keyword
:tags: 12.5.4
*/
module top;
  logic [3:0] sel;
  int r;

  initial begin
    casex (sel) inside
      4'b1?11: r = 1;
      default: r = 2;
    endcase
  end
endmodule
