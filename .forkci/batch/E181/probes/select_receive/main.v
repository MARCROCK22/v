fn kind[U](x U) string {
	return '${U.name} ${x}'
}

fn run[T](x T) {
	ch := chan T{cap: 1}
	ch <- x
	select {
		v := <-ch {
			println(kind(v))
		}
	}
}

fn main() {
	run('s')
}
