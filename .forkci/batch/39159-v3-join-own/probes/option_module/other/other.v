module other

pub struct Box[T] {
pub:
	v T
	t string
}

fn opt() ?Box[int] {
	return Box[int]{ v: 4, t: 'a' }
}

pub fn f() string {
	b := opt() or { return 'none' }
	return '${b.v} ${b.t}'
}
