fn load() map[string]int {
	println('load')
	return {
		'k': 1
	}
}

const table = load()
const x = 'v${table['k']}'

fn main() {
	println(x)
}
