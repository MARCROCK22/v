module other

pub enum Color {
	green
	red
}

pub enum Size {
	red
	big
}

pub struct Pair[A, B] {
pub:
	a A
	b B
	n int = int(sizeof(A))
}

pub fn f() string {
	p := Pair[Color, Size]{
		a: .red
		b: .big
	}
	return '${p.a} ${p.b}'
}
