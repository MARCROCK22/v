fn yes() bool {
	return true
}



fn main() {
	x := if yes() { 'a' } else { 'b' }
	println(x)
}
