// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2637
// Based on https://github.com/aionhw/xezim/issues/2802


/*
:name: stream_unpacked_struct
:description: streaming of unpacked structures and of arrays of structures
:tags: 11.4.14.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  typedef struct { byte a; byte b; } pair_t;
  pair_t s = '{8'h12, 8'h34};
  pair_t arr[2] = '{'{8'h11, 8'h22}, '{8'h31, 8'h42}};
  pair_t q[$];
  byte d[];
  bit [15:0] v;
  bit [31:0] w;

  initial begin
    v = {>> {s}};
    $display(":assert: ('%h' == '1234')", v);
    v = {<< 8 {s}};
    $display(":assert: ('%h' == '3412')", v);
    d = {>> {s}};
    $display(":assert: ((%0d == 2) and ('%h %h' == '12 34'))", d.size(), d[0], d[1]);
    v = {>> {arr[1]}};
    $display(":assert: ('%h' == '3142')", v);
    w = {>> {arr}};
    $display(":assert: ('%h' == '11223142')", w);
    q.push_back('{8'h61, 8'h72});
    q.push_back('{8'h0a, 8'h0b});
    w = {>> {q}};
    $display(":assert: ('%h' == '61720a0b')", w);
  end
endmodule
