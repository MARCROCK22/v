type Table = map[int]string

const table = Table({
	3: 'three'
})

fn main() {
	x := table[4] or { 'none' }
	println(x)
}
