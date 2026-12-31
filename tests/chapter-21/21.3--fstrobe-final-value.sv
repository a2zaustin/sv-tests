// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Adapted from Verilator (https://github.com/verilator/verilator), test_regress/t/t_sys_fstrobe.v
// Placed in the public domain by its author, CC0-1.0


/*
:name: fstrobe_final_value
:description: $fstrobe writes the values at the end of the time step
:tags: 21.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  int fd, n, x;
  int a = 0;

  initial begin
    fd = $fopen("sv_tests_fstrobe_final_value.txt", "w");
    a = 1;
    $fstrobe(fd, "%0d", a);
    a <= 2;
    #1 $fclose(fd);

    fd = $fopen("sv_tests_fstrobe_final_value.txt", "r");
    n = $fscanf(fd, "%d", x);
    $display(":assert: ((%0d, %0d) == (1, 2))", n, x);
    $fclose(fd);
  end
endmodule
