fn yes() bool {
	return true
}


const size = 3

const x = if yes() { 'n=${size}' } else { '' }

fn main() {
	println(x)
}
