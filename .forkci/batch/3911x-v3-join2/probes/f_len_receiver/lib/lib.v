module lib

import value

pub enum Color {
	red
	blue
}

pub fn (c Color) conv() value.Color {
	return if c == .red { value.Color.red } else { value.Color.blue }
}

pub struct Box {
pub:
	c value.Color = Color.red.conv()
}
