type Any = int | string

fn main() {
	q := chan Any{cap: 2}
	q <- Any('a')
	q <- Any(5)
	println(<-q)
	println(<-q)
}
