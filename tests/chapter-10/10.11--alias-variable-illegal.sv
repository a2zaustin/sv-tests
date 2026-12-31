// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1871


/*
:name: net_alias_variable_illegal
:description: alias of variables
:should_fail_because: variables cannot be used in an alias statement
:tags: 10.11
*/
module top;
  logic a, b;
  alias a = b;
endmodule
