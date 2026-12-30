type Value = int | string

const table = {
	'k': Value(3)
	's': 'q'
}
const x = table['k'] is int
const found = if yes() { table['k'] is int } else { table['k'] is int }

fn yes() bool {
	return true
}

fn main() {
	println(x)
	println(found)
}
