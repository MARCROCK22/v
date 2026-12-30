module main

import shape


fn main() {
	f := '${$if shape.on { 'in' } $else { 'out' }}'
	println(f)
}
