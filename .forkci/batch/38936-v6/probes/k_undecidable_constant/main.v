module main

import shape

const a = $if shape.doubled == 10 { 1 } $else { 2 }

fn main() {
	println(a)
}
