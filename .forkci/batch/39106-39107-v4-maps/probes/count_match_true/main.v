fn load() map[string]int {
	println('load')
	return {
		'k': 1
	}
}

const table = load()
const x = match true {
	'k' in table { 'in' }
	else { 'out' }
}

fn main() {
	println(x)
}
