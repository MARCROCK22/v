fn yes() bool {
	return true
}



const x = if yes() {
	a := 2
	b := a * 3
	b + 1
} else {
	0
}

fn main() {
	println(x)
}
