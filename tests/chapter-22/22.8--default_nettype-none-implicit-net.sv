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
:name: default_nettype_none_implicit_net
:description: an implicit net after default_nettype none
:should_fail_because: all nets shall be declared explicitly when the default net type is none
:tags: 22.8
*/
`default_nettype none
module top;
  assign w = 1'b1;
endmodule
