type Value = int | string

const value = Value('abc')

fn main() {
	match value {
		int {
			println(value)
		}
		string {
			println(value.len)
			if true {
				value := 'xy'
				println(value.len)
			}
			println(value.len)
		}
	}
}
