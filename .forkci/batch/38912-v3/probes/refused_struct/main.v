struct Plain {
	x int
}

fn main() {
	mut o := ?Plain(Plain{})
	if o != none {
		o += Plain{}
	}
}
