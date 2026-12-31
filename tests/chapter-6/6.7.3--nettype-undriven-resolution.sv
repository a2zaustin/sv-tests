// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1462


/*
:name: nettype_undriven_resolution
:description: the resolution function of a net without drivers is called at time zero
:tags: 6.7.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  function automatic real biased_sum (input real driver[]);
    biased_sum = 10.0;
    foreach (driver[i])
      biased_sum += driver[i];
  endfunction

  nettype real biased_net with biased_sum;
  biased_net undriven;
  biased_net driven;

  assign driven = 0.0;

  initial begin
    #1;
    $display(":assert: (%f == 10.0)", undriven);
    $display(":assert: (%f == 10.0)", driven);
  end
endmodule
