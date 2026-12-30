@[generated]
module main

struct generic {
	n int
}

fn make(n int) generic {
	return generic{
		n: n
	}
}

fn (g generic) next() generic {
	return make(g.n + 1)
}

struct Tool {
	name string
}

fn (t Tool) use[T](x T) T {
	return x
}

fn id[T](x T) T {
	return x
}

fn main() {
	tool := Tool{'t'}
	println(tool.use(make(2)).n)
	println(id(make(3)).next().n)
	println(id(id(make(4).next())).n)
}
