type Base = int

fn (b Base) str() string {
	return 'Base(${int(b)})'
}

type Mid = Base

type TopOwn = Mid

fn (t TopOwn) str() string {
	return 'TopOwn(${int(t)})'
}

type TopInherit = Mid

struct Holder[T] {
	value T
}

fn (h Holder[T]) get() T {
	return h.value
}

fn same[T](x T) T {
	return x
}

fn main() {
	println(same(Base(1)))
	println(same(Mid(2)))
	println(same(TopOwn(3)))
	println(same(TopInherit(4)))
	println(Holder[TopOwn]{5}.get())
	println(Holder[TopInherit]{6}.get())
}
