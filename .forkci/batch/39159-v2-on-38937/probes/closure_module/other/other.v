module other

pub struct Box[T] {
pub:
	v T
	t string
}

pub fn f() string {
	g := fn () Box[int] {
		return Box[int]{ v: 4, t: 'a' }
	}
	return '${g().v} ${g().t}'
}
