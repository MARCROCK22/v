type Value = int | string

const value = Value('abc')

fn number() int {
	return match value {
		int {
			value + 1
		}
		string {
			value := value.len + 6
			value
		}
	}
}

fn main() {
	println(number())
}
