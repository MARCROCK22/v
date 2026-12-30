type Words = []string

fn (w Words) map(f fn (int) string) []string {
	return [f(w.len)]
}

fn (w Words) filter(f fn (f64) string) string {
	return f(1.5)
}

fn (w Words) sorted(f fn (int, f64) string) string {
	return f(w.len, 2.5)
}

fn kind[U](_ U) string {
	return U.name
}

fn both[U, V](_ U, _ V) string {
	return U.name + ' ' + V.name
}

fn plain(n int) string {
	return n.str()
}

fn mapped_x[T](_ T, words Words) []string {
	return words.map(plain)
}

fn literal_x[T](_ T, words Words) []string {
	return words.map(fn (n int) string {
		return kind(n)
	})
}

fn main() {
	words := Words(['q'])
	println(mapped_x(true, words))
	println(literal_x(true, words))
}
