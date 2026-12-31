// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/655


/*
:name: repeated_genvar_value
:description: loop generate whose genvar value repeats
:tags: 27.4
:should_fail_because: a genvar value is repeated during the evaluation of the loop
*/
module top;
  genvar i;
  for (i = 0; i < 2; i = i) begin : g
    wire w;
  end
endmodule
