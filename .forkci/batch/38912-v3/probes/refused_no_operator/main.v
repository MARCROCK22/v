struct Inner {
	x int
}

fn main() {
	mut o := ?Inner(Inner{})
	if o != none {
		o += Inner{}
	}
}
