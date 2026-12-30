struct Job {
	t thread []int
}

fn same[U](x U) U {
	return x
}

fn pair[U](x U) []U {
	return [x, x]
}

fn main() {
	j := Job{
		t: spawn pair(1)
	}
	println(j.t.wait())
}
