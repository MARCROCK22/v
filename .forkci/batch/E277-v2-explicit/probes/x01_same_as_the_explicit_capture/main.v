// Each lambda has a `mut` use first and a plain use last. The literal beside it has the same body.
struct Counter {
mut:
	n int
}

fn twice(f fn (int) int) int {
	return f(1) * 1000 + f(2)
}

fn grow(mut xs []int, x int) int {
	xs << x
	return xs.len
}

fn put(mut m map[int]int, x int) int {
	m[x] = x
	return m.len
}

fn bump(mut c Counter, x int) int {
	c.n += x
	return c.n
}

fn add(mut xs [2]int, x int) int {
	xs[0] += x
	return xs[0]
}

fn array_param(mut a []int, mut b []int) bool {
	return twice(|x| grow(mut a, x) + a[0]) == twice(fn [mut b] (x int) int {
		return grow(mut b, x) + b[0]
	})
}

fn map_param(mut a map[int]int, mut b map[int]int) bool {
	return twice(|x| put(mut a, x) + a[9]) == twice(fn [mut b] (x int) int {
		return put(mut b, x) + b[9]
	})
}

fn struct_param(mut a Counter, mut b Counter) bool {
	return twice(|x| bump(mut a, x) + a.n * 0) == twice(fn [mut b] (x int) int {
		return bump(mut b, x) + b.n * 0
	})
}

fn fixed_param(mut a [2]int, mut b [2]int) bool {
	return twice(|x| add(mut a, x) + a[1]) == twice(fn [mut b] (x int) int {
		return add(mut b, x) + b[1]
	})
}

fn main() {
	mut a1, mut b1 := [9], [9]
	println('array parameter ${array_param(mut a1, mut b1)} ${a1} ${b1}')
	mut a2 := {
		9: 9
	}
	mut b2 := {
		9: 9
	}
	println('map parameter ${map_param(mut a2, mut b2)} ${a2} ${b2}')
	mut a3, mut b3 := Counter{10}, Counter{10}
	println('struct parameter ${struct_param(mut a3, mut b3)} ${a3.n} ${b3.n}')
	mut a4, mut b4 := [10, 20]!, [10, 20]!
	println('fixed array parameter ${fixed_param(mut a4, mut b4)} ${a4} ${b4}')

	// Variables: the closure has a copy, which keeps its changes between the two calls.
	mut c1, mut d1 := [9], [9]
	lambda1 := twice(|x| grow(mut c1, x) + c1[0])
	literal1 := twice(fn [mut d1] (x int) int {
		return grow(mut d1, x) + d1[0]
	})
	println('array ${lambda1} ${literal1} ${c1} ${d1}')
	mut c2, mut d2 := Counter{10}, Counter{10}
	lambda := twice(|x| bump(mut c2, x) + c2.n * 0)
	literal := twice(fn [mut d2] (x int) int {
		return bump(mut d2, x) + d2.n * 0
	})
	println('struct ${lambda} ${literal} ${c2.n} ${d2.n}')
	mut c3, mut d3 := [10, 20]!, [10, 20]!
	lambda2 := twice(|x| add(mut c3, x) + c3[1])
	literal2 := twice(fn [mut d3] (x int) int {
		return add(mut d3, x) + d3[1]
	})
	println('fixed array ${lambda2} ${literal2} ${c3} ${d3}')
}
