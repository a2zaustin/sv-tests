// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1955


/*
:name: assertoff_scope
:description: $assertoff and $asserton apply to the listed instance only
:tags: 20.12
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module dut;
  int fails = 0;

  task run();
    assert (0) else fails++;
  endtask
endmodule

module top;
  dut a();
  dut b();

  initial begin
    a.run();
    b.run();
    $assertoff(0, top.a);
    a.run();
    b.run();
    $display(":assert: (%0d == 1)", a.fails);
    $display(":assert: (%0d == 2)", b.fails);
    $asserton(0, top.a);
    a.run();
    b.run();
    $display(":assert: (%0d == 2)", a.fails);
    $display(":assert: (%0d == 3)", b.fails);
  end
endmodule
