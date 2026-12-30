struct Config {
	sizes []int
	rows [][]int
}

const c = Config{
	sizes: ['a', 'bb'].map(it.len)
	rows: [[1].map(it * 3)]
}

fn main() {
	println(c.sizes.last() + c.rows[0][0])
}
