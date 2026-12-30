fn load() map[string]int {
	println('load')
	return {
		'k': 1
	}
}

const table = load()
const x = 'z' !in table

fn main() {
	println(x)
}
