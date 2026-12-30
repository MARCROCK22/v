type Num = int | string

fn run[T](x T) {
	f := fn [T](x T) []Num {
		return [Num(x)]
	}
	t := spawn f(x)
	r := t.wait()
	println(r[0] is int)
}

fn main() {
	run(1)
	run('s')
}
