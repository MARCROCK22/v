const table = {
	'a': {
		'b': 3
	}
}
const x = table['a']['b']
const found = if yes() { table['a']['b'] } else { table['a']['b'] }

fn yes() bool {
	return true
}

fn main() {
	println(x)
	println(found)
}
