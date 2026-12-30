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
	n := other() or {
		b := m.Box{}
		'${err.msg()} ${b.e}'
	}
	println(n)
}
