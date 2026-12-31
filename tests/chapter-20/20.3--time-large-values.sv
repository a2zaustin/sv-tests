// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1329


/*
:name: time_large_values
:description: $time keeps all 64 bits and $stime returns the low 32 bits
:tags: 20.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
`timescale 1ns/1ns

module top;
  initial begin
    // 2**53 + 1 cannot be represented by a real
    #(64'd9007199254740992);
    #1;
    $display(":assert: (%0d == 9007199254740993)", $time);
    $display(":assert: (%0d == 1)", $stime);
  end
endmodule
