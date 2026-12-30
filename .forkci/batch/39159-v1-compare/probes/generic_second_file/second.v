module main

import value { Box }

fn gen[T](v T) string {
	l := [Box[T]{ v: v, t: 'a' }]
	return '${l[0].v} ${l[0].t}'
}

fn f() string {
	return gen(4)
}
