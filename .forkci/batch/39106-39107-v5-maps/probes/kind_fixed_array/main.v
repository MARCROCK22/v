const table = {
	'k': [1, 2]!
}
const x = table['k'][1]
const found = if yes() { table['k'][1] } else { table['k'][1] }

fn yes() bool {
	return true
}

fn main() {
	println(x)
	println(found)
}
