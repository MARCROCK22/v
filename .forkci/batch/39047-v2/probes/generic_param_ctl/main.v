struct Item {
	n int = 6
}

fn zero[T]() T {
	x := $zero(T)
	return x
}

fn pointee[T]() int {
	x := $zero(T.pointee_type)
	return x.n
}

fn list[T](x T) int {
	mut a := $zero([]T)
	a << x
	b := $zero(?T)
	if _ := b {
		return -1
	}
	return a.len
}

fn main() {
	println(zero[int]())
	println(zero[Item]().n)
	println(zero[string]() == '')
	println(pointee[&Item]())
	println(list('a'))
}
