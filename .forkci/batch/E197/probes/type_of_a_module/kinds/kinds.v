module kinds

pub enum Color {
	red
	blue
}

pub fn (c Color) tag[T](x T) string {
	return '${c}:${x}'
}
