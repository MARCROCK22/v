pub struct G[T] {
pub mut:
	a T
	b Op = unsafe { nil }
}

type Op = fn (int) int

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
