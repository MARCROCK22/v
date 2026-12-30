struct P {
	x int
}

fn main() {
	p := [P{1}, P{2}, P{3}]
	println(p[0..2].len)
}
