fn load() map[string]int {
	println('load')
	return {
		'k': 1
	}
}

const table = load()
const get = fn () int {
	return table['k']
}
const x = get() + table['k']

fn main() {
	println(x)
}
