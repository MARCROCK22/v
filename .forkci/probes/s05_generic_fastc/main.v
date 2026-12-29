struct Counter {
mut:
	n int
}

fn run[T](x T, last T) {
	mut n := 0
	f := fn [mut n, last] [T](x T) []T {
		n++
		return if n > 1 { [x, last] } else { [x] }
	}
	println(f[T](x))
	println(f[T](x))
	shared c := Counter{}
	g := fn [shared c, last] [T](x T) []T {
		lock c {
			c.n++
		}
		return [last, x]
	}
	println(g[T](x))
	rlock c {
		println(c.n)
	}
	none_ := fn [last] [T]() []T {
		return [last]
	}
	println(none_[T]())
}

fn main() {
	run(1, 2)
	run('a', 'b')
}
