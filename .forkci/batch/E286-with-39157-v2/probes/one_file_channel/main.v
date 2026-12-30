pub struct Box[T] {
pub:
	v T
}

pub struct G[T] {
pub mut:
	b chan Box[T]
}

fn main() {
	b := chan Box[int]{cap: 1}
	g := G{
		b: b
	}
	g.b <- Box[int]{
		v: 3
	}
	c := <-g.b
	println(c.v)
}
