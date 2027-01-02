const saved = pair()

fn pair() [2]f64 {
	return [1.5, 2.5]!
}

fn main() {
	println(saved)
	println(saved[1])
}
