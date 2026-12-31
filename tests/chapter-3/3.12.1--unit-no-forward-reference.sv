// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/811


/*
:name: unit_no_forward_reference
:description: $unit:: does not allow a reference to a variable declared later in the compilation unit
:should_fail_because: $unit adds no special forward referencing capability; the variable is declared after its use
:tags: 3.12.1
*/
module top;
  int x;
  initial x = 5 + $unit::late;
endmodule

int late;
