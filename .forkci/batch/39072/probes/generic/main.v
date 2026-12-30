type Items = []int
fn next[T](a T) int {
	return a.last() + 1
}

fn main() {
	println(next(Items([1, 2])))
	println(next([1, 2]))
}
