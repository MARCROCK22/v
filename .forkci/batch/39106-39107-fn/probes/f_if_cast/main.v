fn yes() bool {
	return true
}



fn main() {
	x := u8(if yes() { 200 } else { 2 })
	println(x)
}
