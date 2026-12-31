// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/668


/*
:name: elab_tasks_generate
:description: elaboration tasks run only in selected generate blocks
:tags: 20.11
*/
module m #(parameter int W = 3) ();
  for (genvar i = 0; i < W; i++) begin : g
    if (i == 0) begin : first
      $info("first iteration");
    end else begin : other
      $info("iteration %0d", i);
    end
  end

  if (W == 1) begin : one
    $error("this block is not selected");
  end else if (W == 2) begin : two
    $fatal(1, "this block is not selected");
  end
endmodule

module top;
  m u();
  $info;
endmodule
