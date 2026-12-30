fn many() ?[]string {
	return none
}

fn main() {
	x := many() or { [] }
	println(x.len)
}
