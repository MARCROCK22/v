fn get(s string) ?string {
	if s == '' {
		return none
	}
	return s + '!'
}

const x = get('abc')

fn run() {
	if x != none {
		y := x
		z := y + '?'
		println(z)
		println(x)
	}
}

fn main() {
	run()
	run()
}
