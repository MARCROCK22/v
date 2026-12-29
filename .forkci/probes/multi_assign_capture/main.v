mut o := 3
f := fn [mut o] () {
	mut a := 0
	mut b := 0
	a, b = o, 1
	o, a = a, o
	println('${a} ${b} ${o}')
}
f()
