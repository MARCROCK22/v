fn only_strings[T](value T) string {
	$if T !is string {
		$compile_error('only strings')
	}
	return 'x'
}

struct V {
	n int
}

fn (a V) == (b V) bool {
	return only_strings(a.n) == only_strings(b.n)
}

fn main() {
	println(V{1}.n)
}
