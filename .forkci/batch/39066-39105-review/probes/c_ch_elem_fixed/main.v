const q = chan [3]int{cap: 2}

fn main() {
	q <- [1, 2, 3]!
	x := <-q
	println(x[2])
}
