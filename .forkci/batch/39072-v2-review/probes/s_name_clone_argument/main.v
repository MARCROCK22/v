import m

type Items = []int

fn count(i Items) int {
	return i.len
}

fn copy(i Items) Items {
	return i.clone()
}

fn main() {
	items := Items([1, 2])
	println(count(items.clone()))
	println(copy(items))
	println(m.make().last() + '!')
}
