import shapes

fn main() {
	for round in 0 .. 3 {
		assert shapes.row_total(shapes.Row{'n${round}'}) == 8
	}
	println('ok')
}
