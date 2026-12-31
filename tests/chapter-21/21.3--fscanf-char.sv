// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/262


/*
:name: fscanf_char
:description: %c reads white space characters
:tags: 21.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  int fd, n;
  logic [7:0] c;

  initial begin
    fd = $fopen("sv_tests_fscanf_char.txt", "w");
    $fwrite(fd, " \n\tA");
    $fclose(fd);

    fd = $fopen("sv_tests_fscanf_char.txt", "r");
    n = $fscanf(fd, "%c", c);
    $display(":assert: ((%0d, %0d) == (1, 32))", n, c);
    n = $fscanf(fd, "%c", c);
    $display(":assert: ((%0d, %0d) == (1, 10))", n, c);
    n = $fscanf(fd, "%c", c);
    $display(":assert: ((%0d, %0d) == (1, 9))", n, c);
    n = $fscanf(fd, "%c", c);
    $display(":assert: ((%0d, %0d) == (1, 65))", n, c);
    $fclose(fd);
  end
endmodule
