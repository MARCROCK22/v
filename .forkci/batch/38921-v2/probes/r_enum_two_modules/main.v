module main

import other

enum Color {
	red
	green
	blue
}

fn (c Color) conv() other.Color {
	return if c == .red { other.Color.red } else { other.Color.blue }
}

fn (c &Color) pconv() other.Color {
	return if *c == .red { other.Color.red } else { other.Color.blue }
}

struct Hold {
	c other.Color
}

fn ret() other.Color {
	return Color.red.conv()
}

fn main() {
	println(other.take(Color.red.conv()))
	h := Hold{
		c: Color.red.conv()
	}
	println(h.c)
	println(ret())
	mut c := other.Color.blue
	c = Color.red.conv()
	println(c)
	println([other.Color.blue, Color.red.conv()])
	println(other.take(Color.red.pconv()))
}
