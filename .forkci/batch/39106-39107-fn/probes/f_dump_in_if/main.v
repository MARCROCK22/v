fn yes() bool {
	return true
}



fn main() {
	x := if yes() { dump(1) } else { dump(2) }
	println(x)
}
