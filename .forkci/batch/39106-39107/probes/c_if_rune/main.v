fn yes() bool {
	return true
}



const x = if yes() { `a` } else { `b` }

fn main() {
	println(x)
}
