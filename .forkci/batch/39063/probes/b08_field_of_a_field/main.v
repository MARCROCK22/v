import os
import config
import config { describe }

struct Inner {
	n int
}

struct Base {
	promoted Inner
}

struct Outer {
	Base
	inner Inner
	name  string
	opt   ?Inner
	list  []Inner
	ref   &Inner = unsafe { nil }
	lim   config.Limits
}

fn (o Outer) handle(a int, b string) {
	println(a.str() + b)
}

struct Box[T] {
	value T
	inner Inner
}

type Shape = Inner | Outer

type Other = Outer

enum Color {
	red
	green
}

interface Named {
	name string
}

@[inline]
fn consume(count int, name string) {
	println(count.str() + name)
}

fn main() {
	outer := Outer{}
	other := Other{}
	box := Box[int]{}
	r := &outer
	println(other.name)
	println(box.value)
	println(r.name)
	$for item in outer.inner.missing.fields {
		println(item.name)
	}
	println(os.args.len > 0)
	println(describe('x'))
	println(config.Limits{}.low)
	println(outer.name)
}
