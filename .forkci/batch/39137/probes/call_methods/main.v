const saved = pair()

fn pair() [2]int {
	return [1, 2]!
}

fn main() {
	println(saved.map(it * 2))
	println(saved.filter(it > 1))
	println(saved.any(it == 2))
	println(saved.all(it == 2))
}
