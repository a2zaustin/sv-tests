// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Adapted from slang (https://github.com/MikePopoloski/slang), tests/unittests/ast/TypeTests.cpp
// Copyright (c) 2015-2026 Michael Popoloski, MIT license, see tests/LICENSE.slang


/*
:name: virtual_interface_modport_clocking
:description: virtual interface with a modport containing a clocking block
:tags: 25.9.1
:unsynthesizable: 1
*/
interface A_Bus(input logic clk);
  wire req, gnt;
  wire [7:0] addr, data;

  clocking sb @(posedge clk);
    input gnt;
    output req, addr;
    inout data;
  endclocking

  modport STB(clocking sb);
endinterface

program T(A_Bus.STB b1, A_Bus.STB b2);
  typedef virtual A_Bus.STB SYNCTB;

  task automatic drive(SYNCTB s, logic [7:0] adr, data);
    if (s.sb.gnt == 0) begin
      s.sb.req <= 1;
      wait (s.sb.gnt == 1);
    end

    s.sb.addr <= adr;
    s.sb.data <= data;

    repeat (2) @s.sb;
    s.sb.req <= 0;
  endtask

  initial begin
    drive(b1, 8'h12, 8'h34);
    drive(b2, 8'h56, 8'h78);
  end
endprogram

module top;
  logic clk;
  A_Bus b1(clk);
  A_Bus b2(clk);
  T tb(b1, b2);
endmodule
