// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/811


/*
:name: module_variable_hides_unit_enum_member
:description: a module variable may have the name of an enum member of the compilation unit and hides it
:tags: 3.12.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
typedef enum logic [1:0] {RED, GREEN} color_t;

module top;
  logic [7:0] GREEN;
  color_t c;

  initial begin
    GREEN = 8'd90;
    c = $unit::GREEN;
    $display(":assert: (%0d == 90)", GREEN);
    $display(":assert: (%0d == 8)", $bits(GREEN));
    $display(":assert: (%0d == 1)", c);
  end
endmodule
