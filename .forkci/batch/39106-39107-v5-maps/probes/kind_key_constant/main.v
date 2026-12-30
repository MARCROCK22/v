const key = 'k'
const table = {
	key: 7
}
const x = table[key]
const found = if yes() { table[key] } else { table[key] }

fn yes() bool {
	return true
}

fn main() {
	println(x)
	println(found)
}
