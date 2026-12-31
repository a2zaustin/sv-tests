// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1231
// Based on https://github.com/aionhw/xezim-core/issues/237


/*
:name: duplicate_definition_name
:description: a module and an interface of one name, which share the definitions name space
:should_fail_because: modules, interfaces, programs and primitives share the definitions name space, where a name shall be declared only once
:tags: 3.13
*/
interface link;
  logic a;
endinterface

module link;
endmodule

module top;
endmodule
