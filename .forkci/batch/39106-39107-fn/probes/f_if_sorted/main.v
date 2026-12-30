fn yes() bool {
	return true
}



fn main() {
	x := if yes() { [2, 1, 3].sorted() } else { []int{} }
	println(x)
}
