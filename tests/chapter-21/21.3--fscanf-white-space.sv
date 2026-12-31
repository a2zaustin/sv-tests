// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1376


/*
:name: fscanf_white_space
:description: white space in a $fscanf format matches across lines and up to the end of the file
:tags: 21.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  int fd, n, a, b;

  initial begin
    fd = $fopen("sv_tests_fscanf_white_space.txt", "w");
    $fwrite(fd, "12\n34\n56\n");
    $fclose(fd);

    fd = $fopen("sv_tests_fscanf_white_space.txt", "r");
    n = $fscanf(fd, "%d %d", a, b);
    $display(":assert: ((%0d, %0d, %0d) == (2, 12, 34))", n, a, b);
    $display(":assert: (%0d == 0)", $feof(fd) != 0);
    // The last directive reads up to the end of the file.
    n = $fscanf(fd, "%d\n", a);
    $display(":assert: ((%0d, %0d) == (1, 56))", n, a);
    $display(":assert: (%0d == 1)", $feof(fd) != 0);
    $fclose(fd);
  end
endmodule
