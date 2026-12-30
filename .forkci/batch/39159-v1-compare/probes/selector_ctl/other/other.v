module other

pub struct Box[T] {
pub:
	v T
	t string
}

pub fn f() string {
	return '${Box[int]{ v: 4, t: 'a' }.v} ${Box[int]{ v: 4, t: 'a' }.t}'
}
