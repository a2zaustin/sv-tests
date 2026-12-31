// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/7
// Based on https://github.com/aionhw/xezim/issues/2379


/*
:name: fmonitor_changes
:description: monitoring prints once for each time step in which an argument changes
:tags: 21.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
`timescale 1ns/1ns

module top;
  int fd, n, t0, a0, lines;
  int a = 0;
  int other = 0;

  initial begin
    fd = $fopen("sv_tests_fmonitor_changes.txt", "w");
    $fmonitor(fd, "%0d %0d", $time, a);
    #5 other = 1;       // not monitored
    #5 a = 1;
    #5 a = 2; a <= 3;   // one line with the final value
    #5 $fclose(fd);

    fd = $fopen("sv_tests_fmonitor_changes.txt", "r");
    n = $fscanf(fd, "%d %d", t0, a0);
    $display(":assert: ((%0d, %0d, %0d) == (2, 0, 0))", n, t0, a0);
    n = $fscanf(fd, "%d %d", t0, a0);
    $display(":assert: ((%0d, %0d, %0d) == (2, 10, 1))", n, t0, a0);
    n = $fscanf(fd, "%d %d", t0, a0);
    $display(":assert: ((%0d, %0d, %0d) == (2, 15, 3))", n, t0, a0);
    n = $fscanf(fd, "%d %d", t0, a0);
    $display(":assert: (%0d == -1)", n);
    $fclose(fd);
  end
endmodule
