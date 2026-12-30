import m

fn main() {
	mut i := m.Item{}
	i.cells[1][[1, 2, 3]!] = 'x'
	println('${i.cells[0].len} ${i.cells[1].len}')
}
