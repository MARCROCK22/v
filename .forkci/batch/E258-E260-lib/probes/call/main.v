fn load() map[string]int {
	println('load')
	return {
		'k': 1
	}
}

fn double(n int) int {
	return n * 2
}

const table = load()
const x = double(table['k'])

fn main() {
	println(x)
}
