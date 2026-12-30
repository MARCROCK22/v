fn get(n int) ?int {
	return n
}

const a = get(5)
const b = get(7)

fn run() {
	if a != none && b != none && a + b == 12 {
		println('yes')
	} else {
		println('no')
	}
}

fn main() {
	run()
}
