struct Plain {
	x int
}

fn main() {
	mut o := ?string('a')
	if o != none {
		o -= 'a'
	}
}
