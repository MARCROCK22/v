fn load() map[string]int {
	println('load')
	return {
		'k': 1
	}
}

const table = load()
const x = table['k']
const y = table['k'] + 1

fn main() {
	println(x)
	println(y)
}
