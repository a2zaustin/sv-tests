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
:name: nonresistive_strength
:description: mos and tran switches keep the strength, except supply that becomes strong
:tags: 28.13
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  logic d = 1, on = 1;
  wire s, p, w;
  wire ns, np, nw;
  wire ts, tp, tw;

  assign (supply0, supply1) s = d;
  assign (pull0, pull1) p = d;
  assign (weak0, weak1) w = d;

  nmos n1 (ns, s, on);
  nmos n2 (np, p, on);
  nmos n3 (nw, w, on);
  tran t1 (ts, s);
  tran t2 (p, tp);
  tranif1 t3 (tw, w, on);

  initial begin
    #1;
    $display(":assert: ('%v' == 'St1')", ns);
    $display(":assert: ('%v' == 'Pu1')", np);
    $display(":assert: ('%v' == 'We1')", nw);
    $display(":assert: ('%v' == 'St1')", ts);
    $display(":assert: ('%v' == 'Pu1')", tp);
    $display(":assert: ('%v' == 'We1')", tw);
    d = 0;
    #1;
    $display(":assert: ('%v' == 'St0')", ns);
    $display(":assert: ('%v' == 'St0')", ts);
    $display(":assert: ('%v' == 'We0')", tw);
  end
endmodule
