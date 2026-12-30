module other

pub enum Color {
	blue
	green
	red
}

pub fn name(c Color) string {
	return c.str()
}
