fn load() map[string]int {
	println('load')
	return {
		'k': 1
	}
}

const table = load()
const x = unsafe { table['k'] + 1 }

fn main() {
	println(x)
}
