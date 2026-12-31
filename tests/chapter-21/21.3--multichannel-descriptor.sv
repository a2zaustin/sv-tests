// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Adapted from Verilator (https://github.com/verilator/verilator), test_regress/t/t_sys_file_basic_mcd.v
// Placed in the public domain by its author, CC0-1.0


/*
:name: multichannel_descriptor
:description: output to several files through combined multichannel descriptors
:tags: 21.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  int m1, m2, fd, n, x, y;

  initial begin
    // Without a type argument, $fopen returns a multichannel descriptor
    // with a single bit set. Bit 0 is the standard output.
    m1 = $fopen("sv_tests_multichannel_1.txt");
    m2 = $fopen("sv_tests_multichannel_2.txt");
    $display(":assert: (%0d == 1)", $onehot(m1));
    $display(":assert: (%0d == 1)", $onehot(m2));
    $display(":assert: (%0d == 1)", m1 != m2);
    $display(":assert: ((%0d, %0d) == (0, 0))", m1[0], m1[31]);

    $fdisplay(m1 | m2, "11");
    $fdisplay(m2, "22");
    $fclose(m1);
    $fclose(m2);

    // With a type argument, it returns a file descriptor with bit 31 set.
    fd = $fopen("sv_tests_multichannel_1.txt", "r");
    $display(":assert: (%0d == 1)", fd[31]);
    n = $fscanf(fd, "%d %d", x, y);
    $display(":assert: ((%0d, %0d) == (1, 11))", n, x);
    $fclose(fd);
    fd = $fopen("sv_tests_multichannel_2.txt", "r");
    n = $fscanf(fd, "%d %d", x, y);
    $display(":assert: ((%0d, %0d, %0d) == (2, 11, 22))", n, x, y);
    $fclose(fd);
  end
endmodule
