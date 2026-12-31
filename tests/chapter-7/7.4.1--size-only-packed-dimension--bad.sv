// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/448


/*
:name: packed_dimension_size_only
:description: packed dimension given as a size instead of a range
:should_fail_because: a packed dimension must be a range, the size form is only allowed for unpacked dimensions
:tags: 7.4.1
*/
module top;

bit [8] x;

endmodule
