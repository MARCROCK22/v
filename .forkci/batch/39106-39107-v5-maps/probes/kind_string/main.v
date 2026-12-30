const table = {
	'k': 'text'
}
const x = table['k'] + '!'
const found = if yes() { table['k'] + '!' } else { table['k'] + '!' }

fn yes() bool {
	return true
}

fn main() {
	println(x)
	println(found)
}
