const table = {
	`x`: 7
}
const x = table[`x`]
const found = if yes() { table[`x`] } else { table[`x`] }

fn yes() bool {
	return true
}

fn main() {
	println(x)
	println(found)
}
