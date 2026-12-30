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
const x = if yes() { table['k'] } else { 0 }

fn main() {
	println(x)
}
