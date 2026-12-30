fn load() map[string]int {
	println('load')
	return {
		'k': 1
	}
}

const table = load()
const x = if table['k'] == 1 { 'one' } else { 'other' }

fn main() {
	println(x)
}
