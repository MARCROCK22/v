type Value = int | string


const value = Value(5)

fn main() {
	x := value in [int, string]
	println(x)
}
