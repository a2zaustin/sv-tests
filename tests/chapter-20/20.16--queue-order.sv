// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1700


/*
:name: stochastic_queue_order
:description: stochastic queues with first-in first-out and last-in first-out order
:tags: 20.16
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  integer st, job, inform;

  initial begin
    $q_initialize(1, 1, 4, st);
    $display(":assert: (%0d == 0)", st);
    $q_initialize(2, 2, 4, st);
    $display(":assert: (%0d == 0)", st);

    for (int q = 1; q <= 2; q++) begin
      $q_add(q, 10, 100, st);
      $q_add(q, 20, 200, st);
    end

    $q_remove(1, job, inform, st);
    $display(":assert: ((%0d, %0d, %0d) == (10, 100, 0))", job, inform, st);
    $q_remove(1, job, inform, st);
    $display(":assert: ((%0d, %0d, %0d) == (20, 200, 0))", job, inform, st);

    $q_remove(2, job, inform, st);
    $display(":assert: ((%0d, %0d, %0d) == (20, 200, 0))", job, inform, st);
    $q_remove(2, job, inform, st);
    $display(":assert: ((%0d, %0d, %0d) == (10, 100, 0))", job, inform, st);
  end
endmodule
