fn first() int {
	return 3
}

struct Box {
	n int = first()
}

fn main() {
	for first, value in ['a', 'b'] {
		println('${first} ${value}')
	}
	for first in 0 .. 2 {
		println(first)
	}
	mut last := 0
	for first := 0; first < Box{}.n; first++ {
		last = first + 1
	}
	println(last)
}
