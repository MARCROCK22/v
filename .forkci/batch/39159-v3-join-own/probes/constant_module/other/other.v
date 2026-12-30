module other

pub struct Box[T] {
pub:
	v T
	t string
}

const box = Box[int]{ v: 4, t: 'a' }

pub fn f() string {
	return '${box.v} ${box.t}'
}
