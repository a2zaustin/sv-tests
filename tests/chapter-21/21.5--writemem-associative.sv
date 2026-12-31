// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1409
// Based on https://github.com/aionhw/xezim/issues/1444


/*
:name: writemem_associative
:description: $writememh of an associative array keeps the addresses
:tags: 21.5
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  bit [7:0] mem [int];
  bit [7:0] back [int];

  initial begin
    mem[3] = 8'h33;
    mem[100] = 8'haa;
    $writememh("sv_tests_writemem_associative.txt", mem);
    $readmemh("sv_tests_writemem_associative.txt", back);
    $display(":assert: (%0d == 2)", back.num());
    $display(":assert: ((%0d, %0d) == (1, 1))", back.exists(3), back.exists(100));
    $display(":assert: ('%h%h' == '33aa')", back[3], back[100]);
  end
endmodule
