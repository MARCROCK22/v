fn yes() bool {
	return true
}



fn main() {
	x := if !yes() { 'a' } else if yes() { 'b' } else { 'c' }
	println(x)
}
