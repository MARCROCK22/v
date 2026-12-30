pub struct Box[T] {
pub:
	v T
}

pub struct G[T] {
pub mut:
	b fn (Box[T]) int = unsafe { nil }
}

fn main() {
	g := G{
		b: fn (b Box[int]) int {
			return b.v
		}
	}
	println(g.b(Box[int]{ v: 3 }))
}
