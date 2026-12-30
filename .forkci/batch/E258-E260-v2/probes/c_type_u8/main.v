fn small(n int) ?u8 {
	if n % 2 == 0 {
		return u8(n)
	}
	return none
}

fn yes() bool {
	return true
}

const x = if yes() {
	mut n := u8(250)
	n += small(1) or { 10 }
	n += small(2) or { 10 }
	n
} else {
	u8(0)
}

fn main() {
	println(x)
}
