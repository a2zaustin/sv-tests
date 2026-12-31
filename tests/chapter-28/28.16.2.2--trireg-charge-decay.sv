// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/593


/*
:name: trireg_charge_decay
:description: a trireg charge decays to x, unless it is driven again in time
:tags: 28.16.2.2
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  logic d, gate;
  trireg (large) #(0, 0, 50) cap;

  nmos n1 (cap, d, gate);

  initial begin
    d = 1; gate = 1;
    #10 gate = 0;
    // driven again 30 after the release: the decay is cancelled
    #30 gate = 1;
    #10 gate = 0;
    #20 $display(":assert: ('%b' == '1')", cap);
    #25 $display(":assert: ('%b' == '1')", cap);
    #10 $display(":assert: ('%b' == 'x')", cap);
    gate = 1;
    #1 $display(":assert: ('%b' == '1')", cap);
  end
endmodule
