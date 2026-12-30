type Items = []int
fn (i Items) total() int {
	return i.len
}

fn main() {
	a := [1, 2]
	println(a.clone().total())
	println(a.reverse().total())
	println(a.filter(it > 1).total())
}
