type Value = int | string


const value = Value('abc')

const x = match value {
	int { value + 1 }
	string { value.len }
}

fn main() {
	println(x)
}
