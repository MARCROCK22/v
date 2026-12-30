fn id[U](u U) U {
	return u
}

fn show[U](u U) string {
	return '${U.name} ${u}'
}

fn run[T](x T) {
	ch := chan f64{cap: 1}
	ch <- 2.5
	select {
		a := <-ch {
		v := a + 1
		r := show(v)
		println(r)
		}
	}
}

fn main() {
	run(1)
	run('s')
}
