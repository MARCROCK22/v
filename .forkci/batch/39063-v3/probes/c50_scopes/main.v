import os
import config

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

fn make() ?Outer {
	return Outer{}
}

fn (o Outer) walk() {
	$for item in o.inner.fields {
		println('receiver ${item.name}')
	}
}

fn walk[T](value T, list []T) {
	$for item in value.fields {
		println('generic ${item.name}')
	}
	for element in list {
		$for item in element.fields {
			println('element ${item.name}')
		}
	}
	other := T{}
	$for item in other.fields {
		println('local ${item.name}')
	}
}

fn main() {
	outer := Outer{}
	outer.walk()
	walk(outer.inner, [outer.inner])
	for element in [outer] {
		$for item in element.inner.fields {
			println('for ${item.name}')
		}
	}
	if found := make() {
		$for item in found.inner.fields {
			println('guard ${item.name}')
		}
	}
	g := fn [outer] (param Inner) {
		$for item in param.fields {
			println('parameter ${item.name}')
		}
		$for item in outer.inner.fields {
			println('captured ${item.name}')
		}
	}
	g(Inner{})
	shape := Shape(outer)
	match shape {
		Outer {
			$for item in shape.inner.fields {
				println('match ${item.name}')
			}
		}
		else {}
	}
	if shape is Outer {
		$for item in shape.inner.fields {
			println('if ${item.name}')
		}
	}
	$for method in Outer.methods {
		$for param in method.params {
			println('param ${param.name}')
		}
		$for attr in method.attributes {
			println('attr ${attr.name}')
		}
	}
	$for field in Outer.fields {
		$for attr in field.attributes {
			println('attr ${attr.name}')
		}
		$if field.typ is Inner {
			value := outer.$(field.name)
			$for item in value.fields {
				println('nested ${item.name}')
			}
		}
		$if field.typ is $struct {
			$for item in field.typ.fields {
				println('typ ${item.name}')
			}
		}
	}
	config.walk()
	println(os.args.len > 0)
}
