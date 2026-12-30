module other

pub enum Color {
	blue
	green
	red
}

pub fn take(c Color) string {
	return c.str()
}
