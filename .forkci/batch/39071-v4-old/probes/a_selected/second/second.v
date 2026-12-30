module second

import first

pub enum Color {
	red
	blue
}

pub fn conv(c first.Color) Color {
	return if c == .red { Color.red } else { Color.blue }
}
