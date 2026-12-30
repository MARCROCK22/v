module second

import first

pub enum Color {
	red
	blue
}

pub fn (c Color) conv() first.Color {
	return if c == .red { first.Color.red } else { first.Color.blue }
}

pub fn get() first.Color {
	return Color.red.conv()
}
