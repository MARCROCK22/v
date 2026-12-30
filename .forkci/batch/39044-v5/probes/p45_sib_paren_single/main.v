struct Counter {
mut:
	n int
}

fn single(mut c Counter) {
	old := (c)
	c.n++
	println(old.n)
}

fn main() {
	mut c := Counter{
		n: 3
	}
	single(mut c)
	mut nums := [1]
	for mut x in nums {
		d := (x)
		println(d + 1)
	}
}
