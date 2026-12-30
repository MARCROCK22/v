fn work(q chan [3]int) {
	q <- [1, 2, 3]!
}

fn main() {
	q := chan [3]int{}
	t := spawn work(q)
	x := <-q
	t.wait()
	println(x)
}
