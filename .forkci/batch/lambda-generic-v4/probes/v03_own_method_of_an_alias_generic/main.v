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

fn mapped_x[T](_ T, words Words) []string {
	return words.map(|x| kind(x))
}

fn mapped_it_x[T](_ T, words Words) []string {
	return words.map(|it| kind(it))
}

fn filtered_x[T](_ T, words Words) string {
	return words.filter(|x| kind(x))
}

fn filtered_it_x[T](_ T, words Words) string {
	return words.filter(|it| kind(it))
}

fn sorted_ab_x[T](_ T, words Words) string {
	return words.sorted(|a, b| both(a, b))
}

fn sorted_xy_x[T](_ T, words Words) string {
	return words.sorted(|x, y| both(x, y))
}

fn main() {
	words := Words(['q'])
	println(mapped_x(true, words))
	println(mapped_it_x(true, words))
	println(filtered_x(true, words))
	println(filtered_it_x(true, words))
	println(sorted_ab_x(true, words))
	println(sorted_xy_x(true, words))
}
