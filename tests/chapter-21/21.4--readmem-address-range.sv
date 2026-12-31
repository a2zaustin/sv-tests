// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Adapted from Verilator (https://github.com/verilator/verilator), test_regress/t/t_sys_readmem_descend.v
// Placed in the public domain by its author, CC0-1.0


/*
:name: readmem_address_range
:description: start and finish addresses of the $readmem tasks
:tags: 21.4
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  int fd;
  logic [7:0] mem [0:7];
  logic [7:0] down [2:0];

  initial begin
    fd = $fopen("sv_tests_readmem_address_range.txt", "w");
    $fwrite(fd, "11\n22\n33\n");
    $fclose(fd);

    // Start above finish: addresses decrease.
    foreach (mem[i]) mem[i] = 8'hff;
    $readmemh("sv_tests_readmem_address_range.txt", mem, 5, 3);
    $display(":assert: ('%h%h%h%h%h' == 'ff332211ff')", mem[2], mem[3], mem[4], mem[5], mem[6]);

    foreach (mem[i]) mem[i] = 8'hff;
    $readmemh("sv_tests_readmem_address_range.txt", mem, 3, 5);
    $display(":assert: ('%h%h%h%h%h' == 'ff112233ff')", mem[2], mem[3], mem[4], mem[5], mem[6]);

    // Without addresses, loading begins at the lowest address.
    $readmemh("sv_tests_readmem_address_range.txt", down);
    $display(":assert: ('%h%h%h' == '112233')", down[0], down[1], down[2]);
  end
endmodule
