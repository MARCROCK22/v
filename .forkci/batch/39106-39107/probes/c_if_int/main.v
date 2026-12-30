fn yes() bool {
	return true
}



const x = if yes() { 1 } else { 2 }

fn main() {
	println(x + 1)
}
