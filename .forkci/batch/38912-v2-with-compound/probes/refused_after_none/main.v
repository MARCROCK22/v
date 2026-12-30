fn main() {
	mut o := ?int(3)
	if o != none {
		o = none
		o += 2
	}
}
