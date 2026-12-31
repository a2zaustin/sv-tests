// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1638


/*
:name: bitstream_cast_size_inv
:description: a bit-stream cast between fixed-size types needs equal sizes
:should_fail_because: the source has 16 bits and the destination type 32 bits
:tags: 6.24.3
*/
module top;
  typedef byte bytes_t [4];
  bytes_t b;
  initial b = bytes_t'(16'h1234);
endmodule
