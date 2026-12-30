const table = {
	1: 'a'
	2: 'b'
}
const x = table[2]
const found = if yes() { table[2] } else { table[2] }

fn yes() bool {
	return true
}

fn main() {
	println(x)
	println(found)
}
