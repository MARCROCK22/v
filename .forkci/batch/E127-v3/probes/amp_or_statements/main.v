fn may(ok bool) !int {
	if !ok {
		return error('no')
	}
	return 40
}

struct Node {
	n int
}

fn get(flag bool) &Node {
	mut calls := 0
	value := if flag {
		calls = may(false) or {
			println('failed')
			3
		}
		&Node{
			n: 1
		}
	} else {
		&Node{
			n: 2
		}
	}
	println(calls)
	return value
}

fn main() {
	println(get(true).n)
	println(get(false).n)
}
