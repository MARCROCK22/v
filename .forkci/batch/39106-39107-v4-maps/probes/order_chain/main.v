fn load() map[string]int {
	println('load')
	return {
		'k': 1
	}
}

const second = {
	'k': table['k'] + 1
}
const third = {
	'k': second['k'] + 1
}
const x = third['k'] + second['k']
const table = load()

fn main() {
	println(x)
}
