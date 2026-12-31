// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/241
// Based on https://github.com/aionhw/xezim/issues/615


/*
:name: sdf_annotate_arguments
:description: optional and empty arguments of $sdf_annotate
:tags: 32.9
:unsynthesizable: 1
*/
module cell_t(input a, output y);
  buf (y, a);
  specify
    (a => y) = (1, 1);
  endspecify
endmodule

module top(input a, output [1:0] y);
  cell_t u1 (a, y[0]);
  cell_t u2 (a, y[1]);

  initial
    if ($test$plusargs("sdf")) begin
      $sdf_annotate("cells.sdf");
      $sdf_annotate("cells.sdf", u1);
      $sdf_annotate("cells.sdf", top.u2, , "sdf.log");
      $sdf_annotate("cells.sdf", u1, "cells.cfg", "sdf.log", "MAXIMUM", "1.0:1.2:1.5", "FROM_MTM");
      $sdf_annotate("cells.sdf", , , , "TOOL_CONTROL");
    end
endmodule
