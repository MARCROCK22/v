fn yes() bool {
	return true
}



const x = if yes() { {'a': 1} } else { {'b': 2} }

fn main() {
	println(x)
}
