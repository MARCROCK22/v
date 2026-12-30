struct Box {
	a [3]int
}

fn main() {
	q := chan [3]int{cap: 2}
	q <- [1, 2, 3]!
	b := Box{
		a: <-q
	}
	println(b.a)
}
