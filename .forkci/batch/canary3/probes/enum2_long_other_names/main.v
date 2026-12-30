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

fn (p &Color) pconv() other.Color {
	return if *p == .red { other.Color.red } else { other.Color.blue }
}

struct Hold {
	v other.Color
}

fn ret() other.Color {
	return Color.red.conv()
}

fn main() {
	println(other.take(Color.red.conv()))
	h := Hold{
		v: Color.red.conv()
	}
	println(h.v)
	println(ret())
	mut d := other.Color.blue
	d = Color.red.conv()
	println(d)
	println([other.Color.blue, Color.red.conv()])
	println(other.take(Color.red.pconv()))
}
