mut o := ?int(3)
f := fn [mut o] () {
	ch := chan ?int{cap: 1}
	ch <- o
	r := <-ch
	println(r)
}
f()
