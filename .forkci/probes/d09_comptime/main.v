struct Pt {
	a int
	b string
}

fn run[T](x T) {
	$if T is int {
		f := fn [T](x T) []T {
			return [x]
		}
		println(f[T](x))
	} $else {
		f := fn [T](x T) map[string]T {
			return {
				'k': x
			}
		}
		println(f[T](x))
	}
	defer {
		h := fn [T](x T) []T {
			return [x, x]
		}
		println(h[T](x))
	}
	for i in 0 .. 2 {
		g := fn [i] [T](x T) []T {
			return []T{len: i + 1, init: x}
		}
		println(g[T](x))
	}
}

fn fields[T](x T) {
	$for field in T.fields {
		f := fn [T](x T) []T {
			return [x, x]
		}
		println('${field.name} ${f(x).len} ${f[T](x).len}')
		g := fn (s string) []string {
			return [s, s]
		}
		println(g(field.name))
	}
}

fn main() {
	run(1)
	run('s')
	fields(Pt{})
}
