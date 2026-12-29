struct A {
	n int
}

struct B {
	n int
	a &A
}

fn tag[T](x T) T {
	println(T.name)
	return x
}

fn (b &B) get() &A {
	return b.a
}

fn pn(a &A) int {
	return a.n
}

fn show[T](x T) {
	println(pn(tag(x).get()))
	println(pn(tag(x).a))
	l := [x]
	println(pn(tag(l)[0].a))
}

fn main() {
	a := &A{1}
	println(pn(tag(a)))
	show(&B{2, a})
}
