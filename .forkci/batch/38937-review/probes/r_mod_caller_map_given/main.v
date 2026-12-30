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
	println([10, 20].map(m.Box{ k: it }.v[1] + it))
}
