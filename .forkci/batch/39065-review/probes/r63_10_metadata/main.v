@[attribute]
struct Route {
	path  string
	count int
}

struct Inner {
	n int
}

struct Outer {
	inner Inner @[Route('a', count: 3)]
	other Inner
}

fn (o Outer) make(inner Inner) Inner {
	return inner
}

fn show[T](value T) {
	$for field in T.fields {
		$for item in field.typ.fields {
			println(item.name)
		}
		$for item in field.unaliased_typ.fields {
			println(item.name)
		}
		$for attr in field.attributes {
			$if attr is Route {
				println(attr.path)
			}
		}
	}
	$for method in T.methods {
		$for item in method.return_type.fields {
			println(item.name)
		}
		$for param in method.params {
			$for item in param.typ.fields {
				println(item.name)
			}
		}
	}
	println(value)
}

fn main() {
	show(Outer{})
	$for field in Outer.fields {
		$for item in field.typ.fields {
			println(item.name)
		}
	}
}
