pub struct Box[T] {
pub:
	v T
}

pub struct G[T] {
pub mut:
	b fn () Box[T] = unsafe { nil }
}

fn main() {
	g := G{
		b: fn () Box[int] {
			return Box[int]{
				v: 3
			}
		}
	}
	println(g.b().v)
}
