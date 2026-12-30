type Value = int | string


const value = Value('abc')

fn main() {
	x := if value is string { value.len } else { 0 }
	println(x)
}
