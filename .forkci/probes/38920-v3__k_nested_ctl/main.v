module main

import m
import b.lib as other

fn main() {
	println(int(m.Box{}.f.k))
	println(int(other.Kind.two))
}
