type Items = []int

fn main() {
	mut a := Items([4, 5, 6])
	println(a.str() + '!')
	println(unsafe { a.pointers().len } + 1)
	a.insert(0, 1)
	a.prepend(2)
	a.delete(1)
	println(a.first() + 1)
	a.delete_last()
	println(a.last() + 1)
	a.reverse_in_place()
	println(a.first() + 1)
	a.clear()
	println(a.len + 1)
}
