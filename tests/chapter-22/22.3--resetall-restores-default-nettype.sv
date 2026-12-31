// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1635


/*
:name: resetall_restores_default_nettype
:description: resetall restores implicit nets of type wire
:tags: 22.3
*/
`default_nettype none
`resetall
module top (input wire a, output wire y);
  assign implicit_net = a;
  assign y = implicit_net;
endmodule
