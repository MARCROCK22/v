type Value = int | string


const value = Value(5)

const x = typeof(value).name

fn main() {
	println(x)
}
