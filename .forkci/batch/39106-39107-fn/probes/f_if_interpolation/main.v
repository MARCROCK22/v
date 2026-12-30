fn yes() bool {
	return true
}


const size = 3

fn main() {
	x := if yes() { 'n=${size}' } else { '' }
	println(x)
}
