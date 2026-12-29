fn run[T](x T, ok bool) !map[string]T {
	f := fn [T](x T, ok bool) !map[string]T {
		if !ok {
			return error('bad')
		}
		return {
			'a': x
		}
	}
	m := f[T](x, ok)!
	println(m['a'])
	return f[T](x, ok)
}

fn main() {
	println(run(1, true)!)
	println(run('s', true)!)
	run(1, false) or { println(err) }
}
