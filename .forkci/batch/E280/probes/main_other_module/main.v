import datatypes

fn size(b ...datatypes.Stack[int]) int {
	if b.len == 0 {
		return 0
	}
	return b[0].len()
}

fn main() {
	println(size())
}
