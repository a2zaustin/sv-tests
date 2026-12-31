// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// SPDX-License-Identifier: Apache-2.0
//
// Adapted from xezim (https://github.com/aionhw/xezim), tests/lrm/sv/c21_io.sv
// Copyright the xezim contributors, Apache-2.0 license, see tests/LICENSE.xezim


/*
:name: readmemh_file_format
:description: comments, addresses, underscores and x digits in a memory file
:tags: 21.4
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  int fd;
  logic [7:0] mem [0:11];

  initial begin
    fd = $fopen("sv_tests_readmemh_file_format.txt", "w");
    $fwrite(fd, "// line comment\n@2\n1A /* block\ncomment */ 2b\n@0 x_F\n@a 7_7\n");
    $fclose(fd);

    foreach (mem[i]) mem[i] = 8'hdd;
    $readmemh("sv_tests_readmemh_file_format.txt", mem);
    $display(":assert: ('%h%h%h%h%h' == 'xfdd1a2bdd')", mem[0], mem[1], mem[2], mem[3], mem[4]);
    $display(":assert: ('%h%h%h' == 'dd77dd')", mem[9], mem[10], mem[11]);
  end
endmodule
