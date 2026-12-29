fn same[T](x T) T {
	return x
}

fn need(s string) string {
	return s
}

struct Num[T] {
	v T
}

fn (n Num[T]) get() T {
	return n.v
}

fn (n Num[T]) twice() Num[T] {
	return n
}

fn (n Num[T]) name() string {
	return 'Num ${n.v}'
}

fn show[T](x T) {
	n := Num[T]{x}
	println(n.get())
	println(same(n).name())
	println(need(same(n).twice().name()))
	println(same(n.get()))
	println(same(same(x)))
}

fn main() {
	show('s')
	show(1.5)
}
