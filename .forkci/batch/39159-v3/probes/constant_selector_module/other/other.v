module other

pub struct Box[T] {
pub:
	v T
	t string
}

const number = Box[int]{ v: 4, t: 'a' }.v

pub fn f() string {
	return '${number} a'
}
