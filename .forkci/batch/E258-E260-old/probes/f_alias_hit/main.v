type Table = map[string]int

const table = Table({
	'a': 1
})

fn main() {
	x := table['a'] or { 7 }
	println(x)
}
