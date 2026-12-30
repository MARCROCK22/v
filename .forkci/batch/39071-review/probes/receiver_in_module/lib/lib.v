module lib

import other

pub enum Color {
	red
	green
	blue
}

pub fn (c Color) conv() other.Color {
	return if c == .red { other.Color.red } else { other.Color.blue }
}

pub fn f() string {
	mut c := other.Color.blue
	c = Color.red.conv()
	mut l := [other.Color.blue]
	l << Color.red.conv()
	return '${c} ${other.name(Color.red.conv())} ${l}'
}
