struct Pair {
	a u8
	b u8
}

fn main() {
	a := [sizeof(Pair)]int{init: 7}
	println(a.len)
	println(a[1])
}
