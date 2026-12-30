fn single[K, V](k K, v V) map[K]V {
	return {
		k: v
	}
}

fn start[K, V](k K, v V) thread map[K]V {
	return spawn single[K, V](k, v)
}

fn wait_for[K, V](t thread map[K]V) map[K]V {
	return t.wait()
}

fn main() {
	println(wait_for(start('a', 1)))
	t := start(2, 'b')
	m := t.wait()
	println(m)
}
