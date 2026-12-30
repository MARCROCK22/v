module other

pub struct Pair[A, B] {
pub:
	a A
	b B
	n int = int(sizeof(A))
}

fn make[A, B](a A, b B) Pair[A, B] {
	return Pair[A, B]{
		a: a
		b: b
	}
}

pub fn f() string {
	return '${make(u8(1), i64(2)).n}'
}
