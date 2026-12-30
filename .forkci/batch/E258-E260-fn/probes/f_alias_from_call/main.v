type Table = map[string]int

const table = Table({
	'a': 1
})

fn load() Table {
	println('load')
	return table
}

fn main() {
	x := load()['z'] or { 7 }
	println(x)
}
