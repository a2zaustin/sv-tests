// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2406
// Based on https://github.com/aionhw/xezim/issues/2437
// Based on https://github.com/aionhw/xezim/issues/2440


/*
:name: assoc_unpacked_struct_key
:description: associative array indexed by an unpacked structure
:tags: 7.8.5
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;

typedef struct {
	int a;
	string b;
} key_t;

int m[key_t];
int calls = 0;
key_t k1, k2, k3;

function automatic key_t mk();
	calls++;
	return '{3, "z"};
endfunction

initial begin
	k1 = '{1, "x"};
	k2 = '{1, "y"};
	k3 = '{1, "x"};
	m[k1] = 5;
	m[k2] = 7;
	// an equal key names the same entry
	m[k3]++;
	$display(":assert: ((%0d == 2) and (%0d == 6) and (%0d == 7))", m.num(), m[k1], m[k2]);
	m.delete(k2);
	$display(":assert: ((%0d == 1) and (%0d == 0) and (%0d == 1))",
		m.num(), m.exists(k2), m.exists(k1));
	m[mk()] = 9;
	k2 = '{3, "z"};
	$display(":assert: ((%0d == 1) and (%0d == 9))", calls, m[k2]);
end

endmodule
