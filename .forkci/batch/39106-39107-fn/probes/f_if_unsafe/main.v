fn yes() bool {
	return true
}



fn main() {
	x := unsafe {
		if yes() { 1 } else { 2 }
	}
	println(x)
}
