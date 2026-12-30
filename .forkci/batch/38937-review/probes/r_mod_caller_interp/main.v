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
	println('${m.Box{}.v} ${m.Box{ k: 2 }.k}')
}
