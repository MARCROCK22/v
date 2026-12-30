module mid

import value { Pair }

pub fn f() string {
	p := &Pair[int, string]{ a: 4, b: 'a', c: 6 }
	return '${p.a} ${p.b} ${p.c}'
}
