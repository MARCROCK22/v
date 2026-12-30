type Table = map[string]int

const table = Table({
	'k': 3
})
const x = table['k']
const found = if yes() { table['k'] } else { table['k'] }

fn yes() bool {
	return true
}

fn main() {
	println(x)
	println(found)
}
