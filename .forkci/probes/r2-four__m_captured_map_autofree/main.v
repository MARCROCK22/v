fn churn() int {
	mut n := 0
	for i in 0 .. 2000 {
		s := [i, i, i, i]
		n += s.len
	}
	return n
}

fn same(x string) map[string]string {
	m := {
		'a': x
	}
	f := fn [m] () map[string]string {
		return m
	}
	return f()
}

fn main() {
	c := same('m')
	churn()
	println(c)
}
