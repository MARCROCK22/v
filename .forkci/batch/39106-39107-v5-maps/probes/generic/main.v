fn load() map[string]int {
	println('load')
	return {
		'k': 1
	}
}

fn pick[T](items map[string]T, key string) T {
	return items[key]
}

const table = load()
const x = if pick(table, 'k') == 1 { pick(table, 'k') + table['k'] } else { 0 }

fn main() {
	println(x)
}
