type Value = int | string


const value = Value('t')

const x = value !is string

fn main() {
	println(x)
}
