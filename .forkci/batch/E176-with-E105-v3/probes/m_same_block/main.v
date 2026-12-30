type Value = int | string

const value = Value('abc')

fn main() {
	match value {
		int {
			println(value)
		}
		string {
			value := value.len
			println(value + 1)
		}
	}
}
