module main

import shape


fn main() {
	b := 1 + $if shape.size == 6 { 10 } $else { 20 }
	println(b)
}
