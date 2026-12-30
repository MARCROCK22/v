pub struct G[T] {
pub mut:
	a T
	b fn (int) int = unsafe { nil }
}

fn twice(x int) int {
	return x * 2
}

fn main() {
	g := G{
		a: 'x'
		b: twice
	}
	println('${g.a} ${g.b(3)}')
}
