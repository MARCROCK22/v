fn yes() bool {
	return true
}



fn main() {
	x := if yes() { u8(200) } else { u8(1) }
	println(x + 100)
}
