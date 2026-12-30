fn load() map[string]int {
	println('load')
	return {
		'k': 1
	}
}

const table = load()
const x = if v := table['z'] { v } else { 9 }

fn main() {
	println(x)
}
