// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/316


/*
:name: non_ansi_shared_inout_net
:description: two non-ansi ports naming the same internal inout net
:tags: 23.2.2.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module bridge(.plus(w), .minus(w));
  inout [15:0] w;
endmodule

module top;
  wire [15:0] a, b;
  logic [15:0] da, db;

  assign a = da;
  assign b = db;

  bridge u(.plus(a), .minus(b));

  initial begin
    da = 16'hc35a;
    db = 'z;
    #1 $display(":assert: (('%h' == 'c35a') and ('%h' == 'c35a'))", a, b);
    da = 'z;
    db = 16'h3ca5;
    #1 $display(":assert: (('%h' == '3ca5') and ('%h' == '3ca5'))", a, b);
  end
endmodule
