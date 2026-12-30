type Table = map[string]int

const table = Table({
	'a': 1
})

fn double(n int) int {
	return n * 2
}

fn main() {
	x := double(table['z'] or { 7 })
	println(x)
}
