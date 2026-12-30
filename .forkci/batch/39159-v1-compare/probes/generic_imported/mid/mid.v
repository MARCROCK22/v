module mid

import value { Box }

fn gen[T](v T) string {
	l := [Box[T]{ v: v, t: 'a' }]
	return '${l[0].v} ${l[0].t}'
}

pub fn f() string {
	return gen(4)
}
