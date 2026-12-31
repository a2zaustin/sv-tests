// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/679


/*
:name: random_18_17_5_rand_join_keeps_order
:description: rand join keeps the order within each of the interleaved sequences
:tags: 18.17.5
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  int t, a, b, c, d;
  int bad;

  initial begin
    repeat (20) begin
      t = 0;
      randsequence (main)
        main : rand join left right;
        left : pa pb;
        right : pc pd;
        pa : { t++; a = t; };
        pb : { t++; b = t; };
        pc : { t++; c = t; };
        pd : { t++; d = t; };
      endsequence
      if (t != 4 || a >= b || c >= d) bad++;
    end
    $display(":assert: (%0d == 0)", bad);
  end
endmodule
