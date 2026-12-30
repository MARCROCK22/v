module other

pub struct Item {
pub:
	n int = 3
}

pub struct Box[T] {
pub:
	v T
	t string
}

pub fn f() string {
	b := &Box[[]Item]{ v: [Item{ n: 4 }], t: 'a' }
	return '${b.v[0].n} ${b.t}'
}
