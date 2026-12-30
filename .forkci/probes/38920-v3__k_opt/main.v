module main

import m
import b.lib

fn main() {
	println(int(m.Box{}.f or { panic('none') }))
	println(int(lib.Kind.two))
}
