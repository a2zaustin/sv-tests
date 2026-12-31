// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/3117


/*
:name: fscanf_unformatted
:description: binary data written with %u and %z is read back unchanged
:tags: 21.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  int fd, n, i;
  logic [31:0] v;

  initial begin
    fd = $fopen("sv_tests_fscanf_unformatted.bin", "wb");
    $fwrite(fd, "%u", 32'hdeadbeef);
    $fwrite(fd, "%z", 32'h5x5z_a5a5);
    $fclose(fd);

    fd = $fopen("sv_tests_fscanf_unformatted.bin", "rb");
    n = $fscanf(fd, "%u", i);
    $display(":assert: ('%0d %h' == '1 deadbeef')", n, i);
    n = $fscanf(fd, "%z", v);
    $display(":assert: ('%0d %h' == '1 5x5za5a5')", n, v);
    $fclose(fd);
  end
endmodule
