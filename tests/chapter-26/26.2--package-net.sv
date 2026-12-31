// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/602
// Based on https://github.com/aionhw/xezim/issues/610
// Based on https://github.com/aionhw/xezim/issues/658


/*
:name: package_net
:description: net declaration and empty item in a package
:tags: 26.2
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
package p;
  parameter W = 8;
  wire [W-1:0] idle;
  ;
endpackage

module top;
  import p::idle;

  initial begin
    #1;
    $display(":assert: ((%0d == 8) and ('%b' == 'zzzzzzzz'))", $bits(p::idle), p::idle);
    $display(":assert: ('%b' == 'z')", idle[7]);
  end
endmodule
