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

fn make[A, B](a A, b B) Pair[A, B] {
	return Pair[A, B]{
		a: a
		b: b
	}
}

pub fn f() string {
	p := make(Color.red, Size.big)
	return '${p.a} ${p.b}'
}
