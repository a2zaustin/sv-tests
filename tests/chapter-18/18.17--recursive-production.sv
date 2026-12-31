// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/679


/*
:name: random_18_17_recursive_production
:description: productions can call each other recursively
:tags: 18.17
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  int n;

  initial begin
    randsequence (main)
      main : step;
      step : { n++; } next;
      next : if (n < 100) step else stop;
      stop : { n += 1000; };
    endsequence
    $display(":assert: (%0d == 1100)", n);
  end
endmodule
