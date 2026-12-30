type Table = map[string]int

const table = Table({
	'a': 1
})

const x = fn (key string) int {
	return table[key] or { 7 }
}

fn main() {
	println('${x('a')} ${x('z')}')
}
