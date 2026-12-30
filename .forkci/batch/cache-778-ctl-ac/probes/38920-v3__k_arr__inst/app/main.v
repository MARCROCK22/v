module main

import m
import b.lib

fn main() {
	println(int(m.Box{}.f[0]))
	println(int(lib.Kind.two))
}
