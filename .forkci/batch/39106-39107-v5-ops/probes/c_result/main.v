fn part(n int) !int {
	if n % 2 == 0 {
		return n / 2
	}
	return error('odd')
}

fn yes() bool {
	return true
}

const x = if yes() {
	mut n := 5
	n += part(1) or { 10 }
	n += part(4) or { 10 }
	n
} else {
	0
}

fn main() {
	println(x)
}
