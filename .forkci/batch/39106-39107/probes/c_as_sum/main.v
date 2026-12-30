type Value = int | string


const value = Value('t')

const x = value as string

fn main() {
	println(x)
}
