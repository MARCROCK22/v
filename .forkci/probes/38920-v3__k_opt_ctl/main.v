module main

import m
import b.lib as other

fn main() {
	println(int(m.Box{}.f or { panic('none') }))
	println(int(other.Kind.two))
}
