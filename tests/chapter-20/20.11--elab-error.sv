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
:name: elab_error
:description: $error as an elaboration system task
:tags: 20.11
:should_fail_because: $error is executed during elaboration
*/
module m #(parameter int W = 4) ();
  if (W < 8) $error("W is %0d, expected at least 8", W);
endmodule

module top;
  m u();
endmodule
