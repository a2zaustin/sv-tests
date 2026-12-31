// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/309


/*
:name: deferred_action_not_call
:description: a deferred assertion action that is not a subroutine call is illegal
:tags: 16.4
:should_fail_because: the action of a deferred assertion has to be a subroutine call
:unsynthesizable: 1
*/
module top;
  logic a, bad;
  always_comb begin
    assert #0 (a) else bad = 1'b1;
  end
endmodule
