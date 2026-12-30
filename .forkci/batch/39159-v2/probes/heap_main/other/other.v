module other

pub struct Box[T] {
pub:
	v T
	t string
}

pub fn g() string {
	return '${Box[int]{ v: 7, t: 'o' }.v}'
}
