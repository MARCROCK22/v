module main

const size = 5
const doubled = size * 2
const level = u8(5)
const on = true

fn main() {
	base := 1
	add := fn [base] (n int) int {
		$if level == 5 {
			return n + base
		}
		return n
	}
	println(add(2))
}
