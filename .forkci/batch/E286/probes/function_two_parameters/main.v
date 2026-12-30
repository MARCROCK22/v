pub struct G[A, B] {
pub mut:
	b fn (A, B) A = unsafe { nil }
}

fn add(x int, s string) int {
	return x + s.len
}

fn main() {
	g := G{
		b: add
	}
	println(g.b(3, 'ab'))
}
