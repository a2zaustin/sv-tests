// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1852
// Based on https://github.com/aionhw/xezim/issues/306
// Based on https://github.com/aionhw/xezim/issues/1688


/*
:name: dpi_formal_types
:description: aggregate, enumeration and typedef formals of imported functions
:tags: 35.5.6
:unsynthesizable: 1
*/
package pk;
  typedef enum int {RED = 1, GRN = 2} color_t;

  typedef struct packed {
    logic [7:0] a;
    logic [31:0] b;
  } packed_t;

  typedef struct {
    real v;
    int k;
  } rec_t;

  typedef real vec3_t [3];
  typedef rec_t rec_arr_t [2];
endpackage

module top;
  import pk::*;

  import "DPI-C" function void f_enum(input color_t i, output color_t o);
  import "DPI-C" function void f_packed(input packed_t i, output logic [99:0] o);
  import "DPI-C" function void f_vec(input vec3_t i, output vec3_t o);
  import "DPI-C" function real f_rec(input rec_t i);
  import "DPI-C" function void f_recs(inout rec_arr_t io);
  import "DPI-C" function void f_misc(input time t, inout integer n, input chandle h);

  color_t c;
  packed_t p;
  logic [99:0] w;
  vec3_t v;
  rec_arr_t r;
  integer n;
  real x;

  initial begin
    f_enum(GRN, c);
    f_packed(p, w);
    f_vec('{1.5, 2.5, 3.5}, v);
    x = f_rec(r[1]);
    x = f_rec('{v: 2.5, k: 3});
    f_recs(r);
    f_misc($time, n, null);
  end
endmodule
