fn yes() bool {
	return true
}



fn main() {
	x := if yes() { [1, 2].map(it * 2) } else { []int{} }
	println(x)
}
