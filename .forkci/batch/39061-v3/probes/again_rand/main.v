module main

import crypto.rand as crand
import rand
import math

fn main() {
	println("${crand.bytes(2)!.len} ${rand.intn(1)!} ${math.sqrt(4)}")
}
