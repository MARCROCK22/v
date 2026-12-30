enum Level {
	low = 70000
}

const n = 70000
const product = int(Level.low) * n
const rest = int(Level.low) * n % 999

fn main() {
	println(product)
	println(rest)
}
