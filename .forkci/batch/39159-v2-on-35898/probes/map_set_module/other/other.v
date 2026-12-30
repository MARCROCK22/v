module other

pub struct Box[T] {
pub:
	v T
	t string
}

pub fn f() string {
	mut m := map[string]Box[int]{}
	m['k'] = Box[int]{ v: 4, t: 'a' }
	return '${m['k'].v} ${m['k'].t}'
}
