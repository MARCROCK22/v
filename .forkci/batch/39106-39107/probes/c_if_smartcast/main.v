type Value = int | string


const value = Value('abc')

const x = if value is string { value.len } else { 0 }

fn main() {
	println(x)
}
