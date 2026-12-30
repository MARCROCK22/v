type Items = []int
fn (i Items) total() int {
	return i.len
}

fn main() {
	a := Items([1, 2])
	println(a.sorted().total() + 1)
	b := a.clone()
	println(b.len + 1)
	println(Items(a.clone()).total() + 1)
}
