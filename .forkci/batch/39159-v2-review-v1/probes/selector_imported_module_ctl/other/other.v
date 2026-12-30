module other

import things { Thing }

pub struct Box[T] {
pub:
	v T
	t string
}

pub fn f() string {
	return Box[Thing]{ v: Thing{ n: 4 }, t: 'a' }.t
}
