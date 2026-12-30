type Value = int | string

const value = Value('abc')

fn main() {
	match value {
		int {
			println(value)
		}
		string {
			value := 'xy'
			println(value.len)
		}
	}
}
