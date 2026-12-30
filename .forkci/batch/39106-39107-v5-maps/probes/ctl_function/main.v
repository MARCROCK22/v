fn load() map[string]int {
	println('load')
	return {
		'k': 1
	}
}

const table = load()

fn main() {
	println(table['k'])
	println('k' in table)
}
