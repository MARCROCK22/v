type Table = map[string]int

const table = Table({
	'a': 1
})

const x = table['z'] or { table['a'] or { 7 } }

fn main() {
	println(x)
}
