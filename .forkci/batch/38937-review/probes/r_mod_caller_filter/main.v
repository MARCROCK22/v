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
	println([3, 10].filter(it > m.Box{}.v[0]))
}
