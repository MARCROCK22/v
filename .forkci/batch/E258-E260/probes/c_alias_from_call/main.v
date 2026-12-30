type Table = map[string]int

const table = Table({
	'a': 1
})

fn load() Table {
	println('load')
	return table
}

const x = load()['z'] or { 7 }

fn main() {
	println(x)
}
