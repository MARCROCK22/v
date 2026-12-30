import m

fn first() int {
	return 7
}

fn second() int {
	return first() * 100 + m.Box{}.n
}

fn main() {
	first := fn () int {
		return 99
	}
	println(m.Box{}.n)
	println(first())
	println(second())
}
