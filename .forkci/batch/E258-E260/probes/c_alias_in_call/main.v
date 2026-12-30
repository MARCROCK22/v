type Table = map[string]int

const table = Table({
	'a': 1
})

fn double(n int) int {
	return n * 2
}

const x = double(table['z'] or { 7 })

fn main() {
	println(x)
}
