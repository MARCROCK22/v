fn big() ?u64 {
	return none
}

const x = big() or { 18446744073709551615 }

fn main() {
	println(x)
}
