import shapes

fn main() {
	for round in 0 .. 3 {
		text := 'r${round}'
		assert shapes.total(text) == 9
		assert text == 'r${round}'
	}
	println('ok')
}
