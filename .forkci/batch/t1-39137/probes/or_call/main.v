const saved = maybe() or { [3, 4]! }

fn maybe() ?[2]int {
	return [1, 2]!
}

fn main() {
	println(saved)
	println(saved[0])
}
