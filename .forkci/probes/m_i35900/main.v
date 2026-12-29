module main

import kind
import shape
import use

fn main() {
	println(kind.describe('a') + ' ' + use.make(shape.Value{ n: 1 })())
}
