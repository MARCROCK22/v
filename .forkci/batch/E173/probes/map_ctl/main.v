struct Vec {
	y int
}

struct Box[T] {
	v T
}

fn show(x int) {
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
