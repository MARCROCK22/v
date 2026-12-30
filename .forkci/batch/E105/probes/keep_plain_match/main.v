type Value = int | string

const value = Value('abc')
const limit = 5

fn main() {
	match 5 {
		limit { println('limit') }
		else { println('other') }
	}
	match limit {
		0...4 { println('low') }
		5 { println('five') }
		else { println('high') }
	}
}
