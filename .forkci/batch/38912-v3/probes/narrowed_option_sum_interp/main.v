type Sum = int | string

fn main() {
	mut o := ?Sum(Sum(7))
	if o != none {
		match o {
			int { println('i${o}') }
			string { println('s') }
		}
	}
}
