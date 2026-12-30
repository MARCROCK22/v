type Value = int | string

const value = Value('abc')

fn main() {
	n := match value {
		int {
			value + 1
		}
		string {
			value := 9
			value
		}
	}
	println(n + 1)
}
