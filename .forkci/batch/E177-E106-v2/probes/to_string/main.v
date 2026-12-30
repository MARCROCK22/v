type Items = []int

const x = (Items([1, 2]).map('n${it}'))

fn main() {
	println(x)
	println(x[1].len)
}
