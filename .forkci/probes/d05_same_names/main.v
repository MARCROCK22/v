fn a[T](x T) {
	pair := fn [T](x T) []T {
		return [x, x]
	}
	println(pair[T](x))
}

fn b[T](x T) {
	pair := [x, x, x]
	i := 1
	println(pair[0])
	println(pair[i])
}

fn c[T](x T) {
	pair := {
		'a': x
	}
	println(pair['a'])
}

fn d[T](x T) {
	if true {
		pair := fn [T](x T) []T {
			return [x]
		}
		println(pair[T](x)[0])
	}
	pair := [x, x]
	println(pair[1])
	println(pair)
}

fn main() {
	a(1)
	b(1)
	c(1)
	d(1)
	a('s')
	b('s')
	c('s')
	d('s')
}
