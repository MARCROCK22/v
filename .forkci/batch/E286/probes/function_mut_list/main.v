pub struct G[T] {
pub mut:
	b fn (mut []T) = unsafe { nil }
}

fn grow(mut list []int) {
	list << 4
}

fn main() {
	g := G{
		b: grow
	}
	mut list := [3]
	g.b(mut list)
	println(list.len)
}
