fn yes() bool {
	return true
}



fn main() {
	x := if yes() { 1 } else { 2 }
	println(x + 1)
}
