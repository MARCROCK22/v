type Items = []int

const x = (Items([1, 2, 3]).filter(it > 1))

fn main() {
	println(x.len)
	println(x[1] + 1)
}
