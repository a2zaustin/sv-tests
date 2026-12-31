// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1206


/*
:name: fread_targets
:description: $fread into an integral variable and into part of a memory
:tags: 21.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  int fd, n;
  logic [15:0] v;
  logic [7:0] m [7:0];

  initial begin
    fd = $fopen("sv_tests_fread_targets.bin", "wb");
    $fwrite(fd, "abcdefgh");
    $fclose(fd);

    foreach (m[i]) m[i] = 8'h00;
    fd = $fopen("sv_tests_fread_targets.bin", "rb");
    n = $fread(v, fd);
    $display(":assert: ('%0d %h' == '2 6162')", n, v);
    // Three elements, starting at address 2
    n = $fread(m, fd, 2, 3);
    $display(":assert: (%0d == 3)", n);
    $display(":assert: ('%h%h%h%h%h' == '0063646500')", m[1], m[2], m[3], m[4], m[5]);
    // Without a start address, loading begins at the lowest address.
    n = $fread(m, fd);
    $display(":assert: (%0d == 3)", n);
    $display(":assert: ('%h%h%h%h' == '66676864')", m[0], m[1], m[2], m[3]);
    $fclose(fd);
  end
endmodule
