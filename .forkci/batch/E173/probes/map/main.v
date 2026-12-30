struct Vec {
	y int
}

struct Box[T] {
	v T
}

fn show[T](x T) {
	f := fn () map[string]int {
		return {
			'a': 5
		}
	}
	println(f()['a'])
	println(x)
}

fn main() {
	show(7)
}
