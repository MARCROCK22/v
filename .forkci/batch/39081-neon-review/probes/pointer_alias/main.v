type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

type IntPtr = &int

fn (p IntPtr) str() string {
	return 'ptr(${*p})'
}

fn same[T](x T) T {
	return x
}

fn main() {
	n := 7
	println(same(IntPtr(&n)))
	id := Id(8)
	println(same(&id))
}
