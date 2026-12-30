fn yes() bool {
	return true
}



fn main() {
	x := if yes() { ' a '.trim_space() } else { 'b'.to_upper() }
	println(x)
}
