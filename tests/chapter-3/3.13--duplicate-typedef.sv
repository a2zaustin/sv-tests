// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1229
// Based on https://github.com/aionhw/xezim-core/issues/235
// Based on https://github.com/aionhw/xezim-core/issues/229


/*
:name: duplicate_typedef
:description: two different typedefs of one name in the compilation-unit scope
:should_fail_because: it is illegal to redeclare a name already declared in the same name space
:tags: 3.13
*/
typedef logic [7:0] data_t;
typedef logic [15:0] data_t;

module top;
  data_t v;
endmodule
