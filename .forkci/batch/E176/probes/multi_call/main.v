type Value = int | string

const value = Value('abc')

fn two() (int, int) {
	return 4, 6
}

fn main() {
	if value is string {
		if true {
			a, value := two()
			println(a + value)
		}
		println(value.len)
	}
}
