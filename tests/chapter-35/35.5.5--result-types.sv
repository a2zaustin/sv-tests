// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/306
// Based on https://github.com/aionhw/xezim/issues/757


/*
:name: dpi_result_types
:description: result types of imported functions
:tags: 35.5.5
:unsynthesizable: 1
*/
module top;
  typedef enum int {RED, GRN} color_t;

  import "DPI-C" function void f_void();
  import "DPI-C" function byte f_byte();
  import "DPI-C" function shortint f_shortint();
  import "DPI-C" function int unsigned f_int();
  import "DPI-C" function longint f_longint();
  import "DPI-C" function real f_real();
  import "DPI-C" function shortreal f_shortreal();
  import "DPI-C" function chandle f_chandle();
  import "DPI-C" function string f_string();
  import "DPI-C" function bit f_bit();
  import "DPI-C" function logic f_logic();
  import "DPI-C" function color_t f_enum();

  color_t c;

  initial begin
    f_void();
    c = f_enum();
    $display("%0d %0d %0d %0d", f_byte(), f_shortint(), f_int(), f_longint());
    $display("%f %f %s", f_real(), f_shortreal(), f_string());
    $display("%b %b %0d", f_bit(), f_logic(), f_chandle() == null);
  end
endmodule
