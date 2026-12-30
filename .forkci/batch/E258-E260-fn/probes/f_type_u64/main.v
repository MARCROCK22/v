fn big() ?u64 {
	return none
}

fn main() {
	x := big() or { 18446744073709551615 }
	println(x)
}
