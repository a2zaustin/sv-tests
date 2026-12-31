// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1560


/*
:name: packed_struct_mixed_state_members
:description: 2-state members of a 4-state packed structure are converted when read
:tags: 7.2.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;

typedef struct packed {
	bit b;
	logic [2:0] f;
} inner_t;

typedef struct packed {
	logic tag;
	inner_t inner;
	bit top_b;
} outer_t;

outer_t s;

initial begin
	s = 'x;
	$display(":assert: ('%b' == 'x')", s.tag);
	$display(":assert: ('%b' == 'xxx')", s.inner.f);
	$display(":assert: ('%b' == '0')", s.top_b);
	$display(":assert: ('%b' == '0')", s.inner.b);
	s.inner.b = 1'b1;
	$display(":assert: ('%b' == '1')", s.inner.b);
end

endmodule
