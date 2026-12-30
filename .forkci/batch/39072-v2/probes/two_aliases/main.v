type Items = []int
type More = Items

fn main() {
	a := More([1, 2])
	println(a.last() + 1)
	println(a.clone()[0] + 1)
	println(a.reverse()[0] + 1)
}
