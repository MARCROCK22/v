type Any = int | string

const q = chan Any{cap: 2}

fn main() {
	q <- Any('a')
	q <- Any(5)
	println(<-q)
	println(<-q)
}
