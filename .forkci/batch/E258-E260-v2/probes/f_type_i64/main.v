fn long(n int) ?i64 {
	if n % 2 == 0 {
		return i64(n) * 5000000000
	}
	return none
}

fn value() i64 {
	mut n := i64(1)
	n += long(1) or { 4000000000 }
	n += long(2) or { 0 }
	return n
}

fn main() {
	println(value())
}
