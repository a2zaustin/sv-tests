// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1410


/*
:name: readmemh_multidimensional
:description: $readmemh loads multidimensional arrays in row-major order
:tags: 21.4
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  int fd;
  logic [7:0] ram [2][3:0];

  initial begin
    fd = $fopen("sv_tests_readmemh_multidimensional.txt", "w");
    $fwrite(fd, "11 22 33 44\n55 66 77 88\n");
    $fclose(fd);

    // Each dimension is loaded from its lowest address.
    $readmemh("sv_tests_readmemh_multidimensional.txt", ram);
    $display(":assert: ('%h%h%h%h' == '11223344')", ram[0][0], ram[0][1], ram[0][2], ram[0][3]);
    $display(":assert: ('%h%h%h%h' == '55667788')", ram[1][0], ram[1][1], ram[1][2], ram[1][3]);
  end
endmodule
