fn yes() bool {
	return true
}



fn main() {
	x := if yes() { ?int(5) } else { ?int(none) }
	println(x or { 0 })
}
