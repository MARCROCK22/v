type Items = []int

fn main() {
	x := (Items([1, 2]).map(it * 2))
	println(x)
	println(x[1] + 1)
}
