type Table = map[string]int

const table = Table({
	'a': 1
})

fn main() {
	x := 'v=${table['z'] or { 7 }}'
	println(x)
}
