module other

pub enum Color {
	blue
	green
	red
}

pub struct Box {
pub:
	n int
}

pub fn (b Box) up() Box {
	return Box{
		n: b.n + 10
	}
}

pub fn take(c Color) string {
	return c.str()
}

pub fn same[T](x T) T {
	return x
}
