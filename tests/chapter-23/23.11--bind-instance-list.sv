// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/452
// Based on https://github.com/aionhw/xezim-core/issues/201


/*
:name: bind_instance_list
:description: bind to listed instances, including an element of an instance array
:tags: 23.11
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
package p;
  int count = 0;
endpackage

module checker_mod;
  int id = 7;
  initial p::count++;
endmodule

module dut;
endmodule

module top;
  dut s[2]();
  dut u2(), u3();

  bind dut : s[1], u3 checker_mod c();

  initial begin
    #1;
    $display(":assert: (%0d == 2)", p::count);
    $display(":assert: ((%0d == 7) and (%0d == 7))", s[1].c.id, u3.c.id);
  end
endmodule
