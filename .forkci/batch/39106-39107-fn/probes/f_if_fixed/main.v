fn yes() bool {
	return true
}



fn main() {
	x := if yes() { [1, 2]! } else { [3, 4]! }
	println(x)
}
