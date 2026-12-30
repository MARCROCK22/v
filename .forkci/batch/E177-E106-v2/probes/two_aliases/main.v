type Items = []int
type Rows = Items

const x = (Rows([1, 2]).map(it * 2))

fn main() {
	println(x)
	println(x[1] + 1)
}
