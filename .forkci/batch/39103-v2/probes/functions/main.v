@[generated]
module main

struct thing {
	n int
}

struct Box[T] {
	v T
}

fn id[T](x T) T {
	return x
}

fn unbox[T](b Box[T]) T {
	return b.v
}

fn boxed[T](v T) Box[T] {
	return Box[T]{v}
}

fn plain(b Box[thing]) int {
	return b.v.n
}

fn result(n int) !Box[thing] {
	if n < 0 {
		return error('negative')
	}
	return Box[thing]{thing{n}}
}

fn main() {
	println(id(Box[thing]{thing{1}}).v.n)
	println(unbox(Box[thing]{thing{2}}).n)
	println(boxed(thing{3}).v.n)
	println(plain(Box[thing]{thing{4}}))
	println(plain(boxed(thing{5})))
	println(plain(boxed[thing](thing{6})))
	println((result(7) or { panic(err) }).v.n)
	result(-1) or { println(err) }
}
