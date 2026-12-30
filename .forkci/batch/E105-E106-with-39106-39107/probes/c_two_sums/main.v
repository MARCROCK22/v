type First = f64 | string
type Second = int | string

const value = Second('abc')
const first = First('abcd')

fn main() {
	match value {
		int { println(value) }
		string { println(value.len) }
	}
	match first {
		f64 { println(first) }
		string { println(first.len) }
	}
	if value is string && value.len == 3 {
		println(value)
	}
	if first is string && first.len == 4 {
		println(first)
	}
}
