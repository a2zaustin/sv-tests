// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1705


/*
:name: fopen_failure
:description: $fopen returns 0 for a missing file and $ferror gives the cause
:tags: 21.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  int fd, err;
  string msg;

  initial begin
    fd = $fopen("sv_tests_no_such_directory/none.txt", "r");
    err = $ferror(fd, msg);
    $display(":assert: (%0d == 0)", fd);
    $display(":assert: (%0d == 1)", err != 0);
    $display(":assert: (%0d == 1)", msg.len() > 0);

    // No error: the result is 0 and the string is cleared.
    fd = $fopen("sv_tests_fopen_failure.txt", "w");
    msg = "stale";
    err = $ferror(fd, msg);
    $display(":assert: (%0d == 1)", fd != 0);
    $display(":assert: (%0d == 0)", err);
    $display(":assert: (%0d == 0)", msg.len());
    $fclose(fd);
  end
endmodule
