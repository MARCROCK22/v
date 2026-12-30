module other

pub struct Box[T] {
pub:
	v T
	t string
}

fn gen[T](v T) string {
	b := &Box[T]{ v: v, t: 'a' }
	return '${b.v} ${b.t}'
}

pub fn f() string {
	return gen(4)
}
