fn yes() bool {
	return true
}

type Value = int | string



const x = if yes() { Value(1) } else { Value('a') }

fn main() {
	println(x is int)
}
