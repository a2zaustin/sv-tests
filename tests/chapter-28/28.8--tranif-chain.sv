// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/795


/*
:name: tranif_chain
:description: a value crosses a chain of pass switches in both directions
:tags: 28.8
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  logic d, en;
  wire x, y, z;
  wire p, q, r;

  assign z = d;
  tranif1 t1 (x, y, en);
  tranif1 t2 (y, z, en);

  assign p = d;
  tranif1 t3 (q, r, en);
  tranif1 t4 (p, q, en);

  initial begin
    en = 1; d = 1;
    #1 $display(":assert: ('%b' == '111111')", {x, y, z, p, q, r});
    d = 0;
    #1 $display(":assert: ('%b' == '000000')", {x, y, z, p, q, r});
    en = 0;
    #1 $display(":assert: ('%b' == 'zz00zz')", {x, y, z, p, q, r});
  end
endmodule
