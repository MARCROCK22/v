fn run[T](x T) {
	pair := fn [T](x T) []T {
		return [x, x]
	}
	r := pair[T](x)
	println(r[0])
	println(r.len)
	for v in pair[T](x) {
		println(v)
	}
	println(pair[T](x)[1])
	println(pair[T](x).len)
	println(pair(x).map('<${it}>'))
	mut all := []T{}
	all << pair[T](x)
	all << x
	println(all)
	println('${pair[T](x)}')
	println(x in pair[T](x))
	println(pair[T](x) == [x, x])
}

fn main() {
	run(1)
	run('s')
}
