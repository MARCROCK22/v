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
	n := if flag { m.Loud{}.n } else { 5 }
	println(n)
}
