// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/27
// Based on https://github.com/aionhw/xezim/issues/561


/*
:name: upward_module_name
:description: upward reference that starts with the name of an enclosing module
:tags: 23.8
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module leaf;
  int seen;
  initial #1 seen = mid.k;
endmodule

module mid #(parameter int K = 0);
  int k = K;
  leaf l();
endmodule

module top;
  mid a();
  mid #(.K(12)) b();
  mid #(.K(34)) c();

  initial begin
    #2;
    $display(":assert: (%0d == 0)", a.l.seen);
    $display(":assert: (%0d == 12)", b.l.seen);
    $display(":assert: (%0d == 34)", c.l.seen);
  end
endmodule
