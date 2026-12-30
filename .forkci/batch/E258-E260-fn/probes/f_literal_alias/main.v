type Table = map[string]int

const table = Table({
	'a': 1
})

fn main() {
	x := fn (key string) int {
		return table[key] or { 7 }
	}
	println('${x('a')} ${x('z')}')
}
