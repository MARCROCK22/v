import other

struct Item {
	s string
}

fn (i Item) size() int {
	return i.s.len
}

fn (i Item) str() string {
	return 'main item ${i.s}'
}

interface Sized {
	size() int
}

fn total(all []Sized) int {
	mut n := 0
	for s in all {
		n += s.size()
	}
	return n
}

fn size_of[T](x T) int {
	return x.size()
}

fn main() {
	a := Item{'abcde'}
	b := other.item()
	println('${a.size()} ${b.size()} ${size_of(a)} ${size_of(b)}')
	mut all := []Sized{}
	all << a
	all << b
	println(total(all))
	println(other.list().map(it.size()))
	println([a].map(it.size()))
	println([a])
	println(a)
}
