type First = f64 | string
type Second = int | string

const first = First('abcd')
const second = Second('abc')

fn main() {
	if first is string {
		println(first.len)
	}
	if second is string {
		println(second.len)
	}
}
