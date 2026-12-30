fn load() map[string]int {
	println('load')
	return {
		'k': 1
	}
}

const table = load()
const x = if v := table['k'] { v } else { 0 }

fn main() {
	println(x)
}
