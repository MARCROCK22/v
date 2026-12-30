struct Box {
	q chan [2]int
}

fn main() {
	q := chan [2]int{cap: 3}
	q <- [1, 2]!
	q <- [3, 4]!
	b := Box{
		q: q
	}
	x := <-b.q
	println(x)
}
