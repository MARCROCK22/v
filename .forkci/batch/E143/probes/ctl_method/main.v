fn load() map[string]int {
	println('load')
	return {
		'k': 1
	}
}

const table = load()
const x = table.len
const y = table.keys()

fn main() {
	println(x)
	println(y)
}
