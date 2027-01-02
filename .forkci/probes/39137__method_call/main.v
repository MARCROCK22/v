struct Maker {
	n int
}

fn (m Maker) pair() [2]int {
	return [m.n, 2]!
}

const maker = Maker{1}
const saved = maker.pair()

fn main() {
	println(saved)
	println(saved[0])
}
