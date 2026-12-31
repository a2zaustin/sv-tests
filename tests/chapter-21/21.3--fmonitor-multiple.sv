// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/3069


/*
:name: fmonitor_multiple
:description: several $fmonitor tasks are active at the same time
:tags: 21.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  int f1, f2, n, x, y;
  int a = 3;

  initial begin
    f1 = $fopen("sv_tests_fmonitor_multiple_1.txt", "w");
    f2 = $fopen("sv_tests_fmonitor_multiple_2.txt", "w");
    $fmonitor(f1, "%0d", a);
    $fmonitor(f2, "%0d", a + 10);
    #5 a = 4;
    #5 $fclose(f1);
    $fclose(f2);

    f1 = $fopen("sv_tests_fmonitor_multiple_1.txt", "r");
    f2 = $fopen("sv_tests_fmonitor_multiple_2.txt", "r");
    n = $fscanf(f1, "%d %d", x, y);
    $display(":assert: ((%0d, %0d, %0d) == (2, 3, 4))", n, x, y);
    n = $fscanf(f2, "%d %d", x, y);
    $display(":assert: ((%0d, %0d, %0d) == (2, 13, 14))", n, x, y);
    $fclose(f1);
    $fclose(f2);
  end
endmodule
