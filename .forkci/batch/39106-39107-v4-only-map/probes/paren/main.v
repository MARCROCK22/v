fn load() map[string]int {
	println('load')
	return {
		'k': 1
	}
}

const table = load()
const x = (table['k'])

fn main() {
	println(x)
}
