type Table = map[string]int

const table = Table({
	'a': 1
})

__global y = table['z'] or { 7 }

fn main() {
	println(y)
}
