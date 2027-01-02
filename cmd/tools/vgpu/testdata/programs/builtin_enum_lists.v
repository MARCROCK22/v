enum Small as u8 {
	a
	b
	c
}

struct Inner {
	x int
}

struct Entry {
mut:
	id  u32
	in_ Inner
}

fn find(e &Entry) &Entry {
	return e
}

fn two() ([]Small, int) {
	return [Small.a, .b, .a], 3
}

fn main() {
	assert sizeof(Small) == 1
	assert sizeof(Entry) == sizeof(u64) * 2
	println(sizeof(Small) == sizeof(u8))
	println(sizeof(u64) * 2)
	list, n := two()
	assert list == [.a, .b, .a]
	println(list == [.a, .b])
	println(list.contains(.b))
	println(list.contains(.c))
	println(list.index(.b))
	println(n)
	mut e := Entry{7, Inner{3}}
	p := find(&e)
	q := &find(p).id
	unsafe {
		*q = 9
	}
	println(e.id)
	r := &find(p).in_
	println(r == &e.in_)
	assert &find(p).in_ == r
	println(voidptr(&find(p).id) == voidptr(q))
}
