import lib

struct Inner {
	z int
}

struct S {
	a Inner
}

fn (s S) m(p int) int {
	return p
}

fn show[T](param T) {
	$for field in param.fields {
		println(field.name)
		$if field.typ is $struct {
			$for sub in field.typ.fields {
				println(sub.name)
			}
		}
	}
	$for method in T.methods {
		$for arg in method.params {
			println(arg.name)
		}
	}
}

fn main() {
	show(S{})
	println(lib.field + lib.method + lib.param + lib.sub)
}
