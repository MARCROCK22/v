fn yes() bool {
	return true
}



const x = if yes() { [1, 2]! } else { [3, 4]! }

fn main() {
	println(x)
}
