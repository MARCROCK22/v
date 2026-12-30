pub struct G[T] {
pub mut:
	b fn (T) !T = unsafe { nil }
}

fn checked(x int) !int {
	if x < 0 {
		return error('low')
	}
	return x * 2
}

fn main() {
	g := G{
		b: checked
	}
	println(g.b(3) or { 0 })
	println(g.b(-1) or { 7 })
}
