fn yes() bool {
	return true
}



fn main() {
	x := if yes() { 1.5 } else { 2.0 }
	println(x)
}
