fn load() map[string]map[string]int {
	println('load')
	return {
		'a': {
			'b': 3
		}
	}
}

const table = load()
const x = table['a']['b']

fn main() {
	println(x)
}
