fn show[T](value T) string {
	return 'v${value}'
}

struct Version {
	n int
}

fn (v Version) str() string {
	return show(v.n)
}

v := Version{1}
x := dump(v)
println(dump(v).n + x.n)
if dump(v).n == 1 {
	println('one')
}
for i in 0 .. dump(v).n {
	println(i)
}
