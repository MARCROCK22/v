type Table = map[string]int

const table = Table({
	'a': 1
})

const x = 1 + (table['z'] or { 7 })

fn main() {
	println(x)
}
