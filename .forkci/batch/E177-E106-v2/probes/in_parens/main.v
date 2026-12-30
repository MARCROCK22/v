type Items = []int

const x = (Items([1, 2]).map(it * 2))

fn main() {
	println(x)
	println(x[1] + 1)
}
