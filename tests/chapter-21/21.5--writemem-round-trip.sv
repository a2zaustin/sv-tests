// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1444


/*
:name: writemem_round_trip
:description: files of the $writemem tasks are read back by the $readmem tasks
:tags: 21.5
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  logic [7:0] mem [0:3];
  logic [7:0] back [0:3];

  initial begin
    mem = '{8'hde, 8'hxf, 8'h0z, 8'h42};

    $writememh("sv_tests_writemem_round_trip_h.txt", mem);
    $readmemh("sv_tests_writemem_round_trip_h.txt", back);
    $display(":assert: ('%h%h%h%h' == 'dexf0z42')", back[0], back[1], back[2], back[3]);

    foreach (back[i]) back[i] = 8'hff;
    $writememb("sv_tests_writemem_round_trip_b.txt", mem, 1, 2);
    $readmemb("sv_tests_writemem_round_trip_b.txt", back, 1, 2);
    $display(":assert: ('%h%h%h%h' == 'ffxf0zff')", back[0], back[1], back[2], back[3]);
  end
endmodule
