// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1281


/*
:name: inside_real_operands
:description: inside compares real and integral values numerically
:tags: 11.4.13
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  real r;
  int unsigned u = 32'hffffffff;
  int n = -3, two = 2;

  initial begin
    r = 4294967295.0;
    $display(":assert: ('%b' == '1')", r inside {u});
    $display(":assert: ('%b' == '1')", r inside {[u:u]});
    r = -3.0;
    $display(":assert: ('%b' == '1')", r inside {n});
    r = 2.5;
    $display(":assert: ('%b' == '0')", r inside {two});
    $display(":assert: ('%b' == '1')", r inside {[2:3]});
    $display(":assert: ('%b' == '1')", two inside {2.0});
  end
endmodule
