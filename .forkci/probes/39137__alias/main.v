type Pair = [2]int

const saved = pair()

fn pair() Pair {
	return Pair([1, 2]!)
}

fn main() {
	println(saved)
	println('${saved}')
	println(saved[1])
	for x in saved {
		println(x)
	}
}
