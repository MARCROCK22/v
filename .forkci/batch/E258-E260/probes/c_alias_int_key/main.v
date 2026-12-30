type Table = map[int]string

const table = Table({
	3: 'three'
})

const x = table[4] or { 'none' }

fn main() {
	println(x)
}
