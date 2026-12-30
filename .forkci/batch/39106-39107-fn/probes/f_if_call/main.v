fn yes() bool {
	return true
}

fn name(n int) string {
	return 'n${n}'
}



fn main() {
	x := if yes() { name(1) } else { name(2) }
	println(x)
}
