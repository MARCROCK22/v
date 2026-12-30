fn yes() bool {
	return true
}



fn main() {
	x := if yes() { []int{} } else { [3] }
	println(x.len)
}
