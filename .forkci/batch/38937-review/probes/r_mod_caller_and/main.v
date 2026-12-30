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
	flag := no()
	if flag && m.Loud{}.n > 0 {
		println('yes')
	}
	println('end')
}
