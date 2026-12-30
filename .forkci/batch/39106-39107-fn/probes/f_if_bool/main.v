fn yes() bool {
	return true
}



fn main() {
	x := if yes() { false } else { true }
	println(x)
}
