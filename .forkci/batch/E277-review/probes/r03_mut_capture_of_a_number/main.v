fn apply(x int, f fn (int) int) int {
	return f(x)
}


fn main() {
	mut n := 1
	f := fn [mut n] (x int) int {
		n++
		return x + n
	}
	println(f(0) + f(0))
	g := apply(2, |x| apply(x, fn [mut n] (y int) int {
		n++
		return y + n
	}) + n)
	println('${g} ${n}')
}
