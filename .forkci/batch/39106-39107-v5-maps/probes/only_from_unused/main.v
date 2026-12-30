fn load() map[string]int {
	println('load')
	return {
		'k': 1
	}
}

const table = load()
const unused = table['k']
const unused_if = if 'k' in table { 1 } else { 0 }

fn main() {
	println('done')
}
