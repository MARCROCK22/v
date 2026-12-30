fn main() {
	mut o := ?int(1)
	for o != none {
		o += 1
		if o > 3 {
			o = none
		}
	}
	println(o == none)
}
