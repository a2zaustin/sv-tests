// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/3052


/*
:name: readmemb_two_state
:description: x and z data is converted to 0 in a 2-state memory
:tags: 21.4
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  int fd;
  bit [3:0] two [0:1];
  logic [3:0] four [0:1];

  initial begin
    fd = $fopen("sv_tests_readmemb_two_state.txt", "w");
    $fwrite(fd, "1x01\nzz11\n");
    $fclose(fd);

    two = '{4'hf, 4'hf};
    $readmemb("sv_tests_readmemb_two_state.txt", two);
    $readmemb("sv_tests_readmemb_two_state.txt", four);
    $display(":assert: ('%b %b' == '1001 0011')", two[0], two[1]);
    $display(":assert: ('%b %b' == '1x01 zz11')", four[0], four[1]);
  end
endmodule
