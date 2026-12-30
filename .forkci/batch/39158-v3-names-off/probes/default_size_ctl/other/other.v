module other

pub struct Pair[A, B] {
pub:
	a A
	b B
	n int = int(sizeof(A))
}

pub fn f() string {
	p := Pair[u8, i64]{
		a: 1
		b: 2
	}
	return '${p.n}'
}
