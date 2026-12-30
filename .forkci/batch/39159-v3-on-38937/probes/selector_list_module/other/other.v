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
	return Box[[]Item]{ v: [Item{ n: 4 }], t: 'a' }.t
}
