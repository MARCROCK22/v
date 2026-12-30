fn part(n int) !int {
	if n % 2 == 0 {
		return n / 2
	}
	return error('odd')
}

fn value() int {
	mut n := 5
	n += part(1) or { 10 }
	n += part(4) or { 10 }
	return n
}

fn main() {
	println(value())
}
