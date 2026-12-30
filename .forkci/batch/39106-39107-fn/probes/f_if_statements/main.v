fn yes() bool {
	return true
}



fn main() {
	x := if yes() {
		a := 2
		b := a * 3
		b + 1
	} else {
		0
	}
	println(x)
}
