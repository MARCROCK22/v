fn f(list []u16) int {
	o := ?u16(list[0])
	if o != none {
		return 1
	}
	return 0
}

fn main() {
	println(f([u16(1)]))
}
