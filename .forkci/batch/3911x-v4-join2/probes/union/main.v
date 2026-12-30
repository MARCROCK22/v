union U {
	name int
	other u8
}

fn main() {
	println(unsafe { U{ name: 5 }.name + 1 })
}
