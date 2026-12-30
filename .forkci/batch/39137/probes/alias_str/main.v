type Pair = [2]int

fn (p Pair) str() string {
	return 'pair ${p[0]}'
}

const saved = pair()

fn pair() Pair {
	return Pair([1, 2]!)
}

fn main() {
	println(saved)
	println('${saved}')
}
