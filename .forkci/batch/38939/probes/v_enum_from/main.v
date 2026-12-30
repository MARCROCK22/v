module main

import m
import palette { Color }

fn main() {
	println(m.n())
	println(Color.from('blue')!)
	println(palette.Color.from('red')!)
	println(palette.from('x'))
}
