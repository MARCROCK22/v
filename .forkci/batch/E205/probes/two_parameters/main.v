struct Job[K, V] {
	t thread map[K][]V
}

fn table[K, V](k K, v V) map[K][]V {
	return {
		k: [v]
	}
}

fn main() {
	j := Job[string, int]{
		t: spawn table('a', 1)
	}
	println(j.t.wait())
	k := Job[int, bool]{
		t: spawn table(2, true)
	}
	println(k.t.wait())
}
