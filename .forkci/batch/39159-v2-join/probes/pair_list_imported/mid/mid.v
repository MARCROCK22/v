module mid

import value { Pair }

pub fn f() string {
	l := [Pair[int, string]{ a: 4, b: 'a', c: 6 }]
	return '${l[0].a} ${l[0].b} ${l[0].c}'
}
