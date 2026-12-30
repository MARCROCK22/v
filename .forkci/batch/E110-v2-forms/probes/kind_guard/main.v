fn first() int {
	return 3
}

struct Box {
	n int = first()
}

fn find(n int) ?int {
	return if n > 0 { n } else { none }
}

fn two() (int, int) {
	return 7, 8
}

fn main() {
	if first := find(4) {
		println(first)
	}
	if first := find(0) {
		println(first)
	} else {
		println('none')
	}
	first, second := two()
	println('${first} ${second}')
	value := find(0) or {
		first_again := Box{}.n
		first_again
	}
	println('err ${value}')
}
