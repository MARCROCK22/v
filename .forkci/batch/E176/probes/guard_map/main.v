type Value = int | string

const value = Value('abc')

fn main() {
	if value is string {
		m := {
			'k': 7
		}
		if value := m['k'] {
			println(value + 1)
		}
		println(value.len)
	}
}
