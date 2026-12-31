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
:name: stochastic_queue_exam
:description: $q_exam reports queue lengths and the longest wait time
:tags: 20.16
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
`timescale 1ns/1ns

module top;
  integer st, job, inform, stat;

  initial begin
    $q_initialize(1, 1, 10, st);
    $q_add(1, 100, 1, st);
    #5 $q_add(1, 200, 2, st);
    #5 $q_remove(1, job, inform, st);

    // Job 200 has been waiting since time 5.
    #100 $q_exam(1, 5, stat, st);
    $display(":assert: ((%0d, %0d) == (105, 0))", stat, st);
    $q_exam(1, 1, stat, st);
    $display(":assert: ((%0d, %0d) == (1, 0))", stat, st);
    $q_exam(1, 3, stat, st);
    $display(":assert: ((%0d, %0d) == (2, 0))", stat, st);
  end
endmodule
