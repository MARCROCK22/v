module main

import value { Box }

fn gen[T](v T) string {
	b := &Box[T]{ v: v, t: 'a' }
	return '${b.v} ${b.t}'
}

fn f() string {
	return gen(4)
}
