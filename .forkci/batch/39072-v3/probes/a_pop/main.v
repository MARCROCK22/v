type Items = []int

fn main() {
	mut a := Items([4, 5, 6])
	println(a.pop() + 1)
	println(a.pop_left() + 1)
	println(a)
}
