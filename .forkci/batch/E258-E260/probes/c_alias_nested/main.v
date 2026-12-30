type Table = map[string]int

const table = Table({
	'a': 1
})

const x = table['y'] or { table['z'] or { 7 } }

fn main() {
	println(x)
}
