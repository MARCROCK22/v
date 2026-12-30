fn yes() bool {
	return true
}



const x = if yes() { 1.5 } else { 2.0 }

fn main() {
	println(x)
}
