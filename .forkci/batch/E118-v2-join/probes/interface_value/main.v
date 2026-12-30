const inc = add_mut

interface Shape {
mut:
	grow(n int)
}

struct Square {
mut:
	side int
}

fn (mut s Square) grow(n int) {
	s.side += n
}

fn add_mut(mut s Shape) {
	s.grow(2)
}

fn main() {
	mut s := Shape(Square{
		side: 3
	})
	inc(mut s)
	println((s as Square).side)
}
