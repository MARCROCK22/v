fn load() map[string]int {
	println('load')
	return {
		'k': 1
	}
}

const b = if 'k' in table { a + 1 } else { 0 }
const a = table['k']
const table = load()

fn main() {
	println(a)
	println(b)
}
