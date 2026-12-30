module kinds

pub enum Color {
	red
	blue
}

pub fn (c Color) tag[T](x T) string {
	return '${c}:${x}'
}

pub type Any = int | string

pub fn (v Any) label[T](x T) string {
	return if v is int { 'int:${x}' } else { 'other:${x}' }
}

pub interface Named {
	name string
}

pub fn (n Named) greet[T](x T) string {
	return '${n.name}:${x}'
}

pub struct User {
pub:
	name string
}

pub fn inside() string {
	c := Color.red
	f := c.tag[int]
	return f(7)
}
