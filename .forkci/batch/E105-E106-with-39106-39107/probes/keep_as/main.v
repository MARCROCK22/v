type Value = int | string

const value = Value('abc')
const limit = 5

fn main() {
	println((value as string).len)
}
