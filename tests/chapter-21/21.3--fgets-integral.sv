// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2964


/*
:name: fgets_integral
:description: $fgets stops when an integral variable is full
:tags: 21.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  int fd, n;
  logic [15:0] v;

  initial begin
    fd = $fopen("sv_tests_fgets_integral.txt", "w");
    $fwrite(fd, "abc\nd");
    $fclose(fd);

    fd = $fopen("sv_tests_fgets_integral.txt", "r");
    n = $fgets(v, fd);
    $display(":assert: ('%0d %h' == '2 6162')", n, v);
    n = $fgets(v, fd);
    $display(":assert: ('%0d %h' == '2 630a')", n, v);
    n = $fgets(v, fd);
    $display(":assert: (%0d == 1)", n);
    n = $fgets(v, fd);
    $display(":assert: (%0d == 0)", n);
    $fclose(fd);
  end
endmodule
