module other

pub struct Box[T] {
pub:
	v T
	t string
}

fn arg(b Box[int]) string {
	return '${b.v} ${b.t}'
}

pub fn f() string {
	return arg(Box[int]{ v: 4, t: 'a' })
}
