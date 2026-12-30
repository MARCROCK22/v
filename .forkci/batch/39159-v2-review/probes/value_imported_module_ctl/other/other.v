module other

import things { Thing }

pub struct Box[T] {
pub:
	v T
	t string
}

pub fn f() string {
	l := [Box[Thing]{ v: Thing{ n: 4 }, t: 'a' }]
	b := l[0]
	return '${b.v.n} ${b.t}'
}
