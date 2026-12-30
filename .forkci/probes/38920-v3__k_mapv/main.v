module main

import m
import b.lib

fn main() {
	println(int(m.Box{}.f['a']))
	println(int(lib.Kind.two))
}
