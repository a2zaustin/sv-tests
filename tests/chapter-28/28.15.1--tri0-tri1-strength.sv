// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/770


/*
:name: tri0_tri1_strength
:description: tri0 and tri1 nets pull with pull strength
:tags: 28.15.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  logic en = 0;
  tri0 a;
  tri1 b, c;

  assign a = en ? 1'b1 : 1'bz;
  assign b = en ? 1'b0 : 1'bz;
  // a weak driver does not override the pull
  assign (weak0, weak1) c = 1'b0;

  initial begin
    #1;
    $display(":assert: ('%v' == 'Pu0')", a);
    $display(":assert: ('%v' == 'Pu1')", b);
    $display(":assert: ('%b' == '1')", c);
    en = 1;
    #1;
    $display(":assert: ('%v' == 'St1')", a);
    $display(":assert: ('%v' == 'St0')", b);
  end
endmodule
