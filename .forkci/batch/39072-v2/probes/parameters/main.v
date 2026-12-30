type Items = []int
fn by_value(a Items) int {
	return a.last() + 1
}

fn by_ref(a &Items) int {
	return a.last() + 1
}

fn by_mut(mut a Items) int {
	return a.pop() + 1
}

fn main() {
	mut a := Items([1, 2])
	println(by_value(a))
	println(by_ref(&a))
	println(by_mut(mut a))
	println(a)
}
