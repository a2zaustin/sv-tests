// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/458


/*
:name: resistive_mos_strength
:description: resistive mos switches reduce the strength of the data
:tags: 28.14
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  logic d = 1, on = 1, off = 0;
  wire s, t, p, w;
  wire rs, rt, rp, rw, rpm, rcm;

  assign (supply0, supply1) s = d;
  assign (strong0, strong1) t = d;
  assign (pull0, pull1) p = d;
  assign (weak0, weak1) w = d;

  rnmos m1 (rs, s, on);
  rnmos m2 (rt, t, on);
  rnmos m3 (rp, p, on);
  rnmos m4 (rw, w, on);
  rpmos m5 (rpm, t, off);
  rcmos m6 (rcm, t, on, off);

  initial begin
    #1;
    $display(":assert: ('%v' == 'Pu1')", rs);
    $display(":assert: ('%v' == 'Pu1')", rt);
    $display(":assert: ('%v' == 'We1')", rp);
    $display(":assert: ('%v' == 'Me1')", rw);
    $display(":assert: ('%v' == 'Pu1')", rpm);
    $display(":assert: ('%v' == 'Pu1')", rcm);
    d = 0;
    #1;
    $display(":assert: ('%v' == 'Pu0')", rs);
    $display(":assert: ('%v' == 'We0')", rp);
  end
endmodule
