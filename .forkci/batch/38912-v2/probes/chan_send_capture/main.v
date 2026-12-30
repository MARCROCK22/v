mut o := 3
f := fn [mut o] () {
	ch := chan int{cap: 1}
	ch <- o
	println(<-ch)
}
f()
