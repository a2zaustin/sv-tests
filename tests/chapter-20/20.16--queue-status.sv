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
:name: stochastic_queue_status
:description: status codes of the stochastic queue tasks
:tags: 20.16
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  integer st, job, inform, full;

  initial begin
    $q_initialize(1, 1, 1, st);
    $display(":assert: (%0d == 0)", st);
    full = $q_full(1, st);
    $display(":assert: ((%0d, %0d) == (0, 0))", full, st);
    $q_remove(1, job, inform, st);
    $display(":assert: (%0d == 3)", st);
    $q_add(1, 10, 100, st);
    $display(":assert: (%0d == 0)", st);
    full = $q_full(1, st);
    $display(":assert: ((%0d, %0d) == (1, 0))", full, st);
    $q_add(1, 20, 200, st);
    $display(":assert: (%0d == 1)", st);
    $q_add(7, 20, 200, st);
    $display(":assert: (%0d == 2)", st);
    $q_initialize(3, 9, 1, st);
    $display(":assert: (%0d == 4)", st);
    $q_initialize(4, 1, 0, st);
    $display(":assert: (%0d == 5)", st);
    $q_initialize(1, 1, 1, st);
    $display(":assert: (%0d == 6)", st);
  end
endmodule
