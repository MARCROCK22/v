fn load() map[string]int {
	println('load')
	return {
		'k': 1
	}
}

fn yes() bool {
	return true
}

const table = load()
const x = 'k' in table && yes()

fn main() {
	println(x)
}
