fn yes() bool {
	return true
}

type Table = map[string]int

const table = Table({
	'a': 1
})

fn main() {
	x := if yes() { table['z'] or { 7 } } else { 0 }
	println(x)
}
