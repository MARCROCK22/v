fn main() {
	mut o := ?string('a'.repeat(3))
	if o != none {
		for i in 0 .. 3 {
			o += '${i}'
		}
		println(o)
	}
	println(o or { '' })
}
