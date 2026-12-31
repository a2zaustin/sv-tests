// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/25
// Based on https://github.com/aionhw/xezim/issues/2134


/*
:name: m_format_scope
:description: %m names the instance, block or subroutine that holds the call
:tags: 21.2
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module sub #(parameter string NAME = "") ();
  function string where();
    return $sformatf("%m");
  endfunction

  initial begin : blk
    $display(":assert: ('%m' == '%s.blk')", NAME);
    $display(":assert: ('%s' == '%s.where')", where(), NAME);
  end

  final $display(":assert: ('%m' == '%s')", NAME);
endmodule

module top;
  sub #(.NAME("top.u0")) u0();
  sub #(.NAME("top.u1")) u1();

  initial #5 $finish;
endmodule
