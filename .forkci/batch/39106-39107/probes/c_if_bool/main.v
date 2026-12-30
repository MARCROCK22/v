fn yes() bool {
	return true
}



const x = if yes() { false } else { true }

fn main() {
	println(x)
}
