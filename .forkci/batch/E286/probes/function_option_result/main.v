pub struct G[T] {
pub mut:
	b fn (T) ?T = unsafe { nil }
}

fn maybe(x int) ?int {
	if x < 0 {
		return none
	}
	return x * 2
}

fn main() {
	g := G{
		b: maybe
	}
	println(g.b(3) or { 0 })
	println(g.b(-1) or { 7 })
}
