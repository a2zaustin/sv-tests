// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2148


/*
:name: dpi_export_function
:description: exported functions with and without a C name
:tags: 35.7
:unsynthesizable: 1
*/
module sub #(parameter int ID = 0) ();
  export "DPI-C" function get_id;
  export "DPI-C" sv_scale = function scale;

  function int get_id();
    return ID;
  endfunction

  function automatic void scale(input real x, output real y);
    y = x * ID;
  endfunction
endmodule

module top;
  sub #(.ID(1)) u0();
  sub #(.ID(2)) u1();
endmodule
