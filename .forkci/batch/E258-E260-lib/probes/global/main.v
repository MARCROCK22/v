fn load() map[string]int {
	println('load')
	return {
		'k': 1
	}
}

const table = load()
const x = if table['k'] == 1 { 5 } else { 6 }

__global y = table['k']

fn main() {
	println(x)
	println(y)
}
