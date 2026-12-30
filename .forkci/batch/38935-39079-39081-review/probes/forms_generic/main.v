type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

fn rows[T](x T) [][]T {
	return [[x], [x, x]]
}

fn dict[T](x T) map[string]T {
	return {
		'k': x
	}
}

fn show[T](x T, n int) {
	println(match n {
		1 { rows(x)[0] }
		else { []T{} }
	})
	println(if n == 1 { rows(x)[1] } else { []T{} })
	println(rows(x)[0])
	println(unsafe { rows(x) })
	println(rows(x).first())
	a := rows(x)[1]
	println(a)
	b := rows(x).first()
	println(b)
	println(rows(x).map(it))
	println([dict(x)])
	println([dict(x)][0])
	c := unsafe { dict(x) }
	println(c)
}

fn main() {
	show(7, 1)
	show(Id(8), 1)
}
