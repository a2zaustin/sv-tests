// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/655


/*
:name: dpi_unnamed_formal
:description: import declaration with unnamed formal arguments
:tags: 35.5.4
:unsynthesizable: 1
*/
module top;
  import "DPI-C" function int f(int, input real);
  import "DPI-C" function void g(output logic [7:0]);

  int a;
  logic [7:0] b;

  initial begin
    a = f(1, 2.0);
    g(b);
  end
endmodule
