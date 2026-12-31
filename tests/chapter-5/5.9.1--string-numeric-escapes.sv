// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Adapted from Verilator (https://github.com/verilator/verilator), test_regress/t/t_string_octal.v
// Placed in the public domain by its author, CC0-1.0


/*
:name: string_numeric_escapes
:description: octal escapes take one to three digits and hexadecimal escapes one or two
:tags: 5.9.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  string s;

  initial begin
    s = "\102\3\12.\1034\x41\x9z\v\f\a";
    $display(":assert: (%0d == 12)", s.len());
    $display(":assert: (%0d == 66)", s.getc(0));
    $display(":assert: (%0d == 3)", s.getc(1));
    $display(":assert: (%0d == 10)", s.getc(2));
    $display(":assert: (%0d == 46)", s.getc(3));
    $display(":assert: (%0d == 67)", s.getc(4));
    $display(":assert: (%0d == 52)", s.getc(5));
    $display(":assert: (%0d == 65)", s.getc(6));
    $display(":assert: (%0d == 9)", s.getc(7));
    $display(":assert: (%0d == 122)", s.getc(8));
    $display(":assert: (%0d == 11)", s.getc(9));
    $display(":assert: (%0d == 12)", s.getc(10));
    $display(":assert: (%0d == 7)", s.getc(11));
  end
endmodule
