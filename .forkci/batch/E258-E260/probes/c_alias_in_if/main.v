fn yes() bool {
	return true
}

type Table = map[string]int

const table = Table({
	'a': 1
})

const x = if yes() { table['z'] or { 7 } } else { 0 }

fn main() {
	println(x)
}
