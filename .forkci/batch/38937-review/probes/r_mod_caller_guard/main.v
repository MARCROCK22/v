import m

fn other() !string {
	return error('mine')
}

fn nine() ?int {
	return 9
}

fn no() bool {
	return false
}

fn main() {
	if x := nine() {
		println(m.Box{}.g + x * 10)
	}
}
