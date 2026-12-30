type Value = int | string


const value = Value(5)

fn main() {
	x := typeof(value).name
	println(x)
}
