module main

import shape


fn main() {
	x := 1
	s := $if shape.size == 6 { x } $else { 5 }
	println(s)
}
