struct P {
	x int
}

fn main() {
	q := chan [2]P{cap: 1}
	q <- [P{1}, P{2}]!
	x := <-q
	println(x[1].x)
}
