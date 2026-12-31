// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2805
// Based on https://github.com/aionhw/xezim/issues/2833


/*
:name: bitstream_cast_unpacked_struct
:description: bit-stream casts between unpacked structures, vectors and arrays
:tags: 6.24.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  typedef struct { byte a; byte b; } pair_t;
  typedef struct { shortint head; byte tail []; } packet_t;
  typedef bit [15:0] word_t;
  typedef byte bytes_t [2];

  pair_t p = '{8'h12, 8'h34};
  pair_t q;
  packet_t d;
  word_t w;
  bytes_t f;

  initial begin
    w = word_t'(p);
    q = pair_t'(16'h5678);
    f = bytes_t'(p);
    // the dynamic array takes the bits that the fixed members leave
    d = packet_t'(64'h1122334455667788);
    $display(":assert: ('%h' == '1234')", w);
    $display(":assert: ('%h%h' == '5678')", q.a, q.b);
    $display(":assert: ('%h%h' == '1234')", f[0], f[1]);
    $display(":assert: ('%h' == '1122')", d.head);
    $display(":assert: (%0d == 6)", d.tail.size());
    $display(":assert: ('%h%h' == '3388')", d.tail[0], d.tail[5]);
  end
endmodule
