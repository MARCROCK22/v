fn load() map[string]int {
	println('load')
	return {
		'k': 1
	}
}

const table = load()
const x = [table['k'], 2]

fn main() {
	println(x)
}
