type Texts = []string

fn work() int {
	a := Texts(['a'.repeat(2), 'b'.repeat(1)])
	b := a.clone()
	c := a.reverse()
	d := a.filter(it.len > 1)
	return b.len + c.len + d.len + a.last().len
}

fn main() {
	mut n := 0
	for _ in 0 .. 100 {
		n += work()
	}
	println(n)
}
