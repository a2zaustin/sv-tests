// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/3114


/*
:name: fseek_origin
:description: $fseek relative to the current position and to the end of the file
:tags: 21.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  int fd, n, c;

  initial begin
    fd = $fopen("sv_tests_fseek_origin.bin", "wb");
    $fwrite(fd, "abcdef");
    $fclose(fd);

    fd = $fopen("sv_tests_fseek_origin.bin", "rb");
    repeat (4) c = $fgetc(fd);
    n = $fseek(fd, -2, 1);
    $display(":assert: ((%0d, %0d) == (0, 2))", n, $ftell(fd));
    c = $fgetc(fd);
    $display(":assert: (%0d == 99)", c);
    n = $fseek(fd, -1, 2);
    $display(":assert: ((%0d, %0d) == (0, 5))", n, $ftell(fd));
    c = $fgetc(fd);
    $display(":assert: (%0d == 102)", c);
    n = $rewind(fd);
    c = $fgetc(fd);
    $display(":assert: ((%0d, %0d) == (0, 97))", n, c);
    $fclose(fd);
  end
endmodule
