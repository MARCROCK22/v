type Value = int | string

const value = Value('abc')

fn main() {
	if value is string {
		mut n := 0
		for n < 2 {
			value := n * 10
			println(value + 1)
			n++
		}
		println(value.len)
	}
}
