type Value = int | string


const value = Value('t')

fn main() {
	x := value !is string
	println(x)
}
