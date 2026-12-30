type Items = []int

const source = Items([1, 2])
const x = (source.map(it * 2))

fn main() {
	println(x)
	println(x[1] + 1)
}
