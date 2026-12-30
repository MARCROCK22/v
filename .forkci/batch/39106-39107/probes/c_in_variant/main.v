type Value = int | string


const value = Value(5)

const x = value in [int, string]

fn main() {
	println(x)
}
