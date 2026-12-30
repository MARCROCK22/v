fn yes() bool {
	return true
}



fn main() {
	x := if yes() { if !yes() { 1 } else { 2 } } else { 3 }
	println(x)
}
