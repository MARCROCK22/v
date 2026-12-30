module other

pub struct Pair[A, B] {
pub:
	a A
	b B
	n int = int(sizeof(A))
}

pub fn f() string {
	p := Pair[int, u8]{
		a: 300
		b: 2
	}
	return '${p.a} ${p.b}'
}
