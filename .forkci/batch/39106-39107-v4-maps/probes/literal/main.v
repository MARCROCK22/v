fn next() int {
	println('next')
	return 5
}

const table = {
	'a': next()
	'b': 2
}
const x = table['a']
const y = table['b']

fn main() {
	println(x)
	println(y)
}
