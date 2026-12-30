struct Scale {
	by int
}

fn (s Scale) of[U](value U) int {
	return s.by * int(value)
}

fn (s Scale) name[U](_ U) string {
	return U.name
}

fn kind[U](_ U) string {
	return U.name
}

fn sorted_x[T](s Scale, xs []T) []T {
	return xs.sorted(|a, b| s.of(a) < s.of(b))
}

fn sorted_back_x[T](s Scale, xs []T) []T {
	return xs.sorted(|a, b| s.of(b) < s.of(a))
}

fn swapped_x[T](s Scale, xs []T) []T {
	return xs.sorted(|b, a| s.of(b) < s.of(a))
}

fn mapped_x[T](s Scale, xs []T) []int {
	return xs.map(|it| s.of(it))
}

fn named_x[T](s Scale, xs []T) []string {
	return xs.map(|it| s.name(it))
}

fn of_a_function_x[T](s Scale, xs []T) []string {
	return xs.map(|it| kind(it))
}

fn filtered_x[T](s Scale, xs []T) []T {
	return xs.filter(|it| s.of(it) > 2)
}

fn any_of_x[T](s Scale, xs []T) bool {
	return xs.any(|it| s.of(it) > 2)
}

fn all_of_x[T](s Scale, xs []T) bool {
	return xs.all(|it| s.of(it) > 2)
}

fn counted_x[T](s Scale, xs []T) int {
	return xs.count(|it| s.of(it) > 2)
}

fn nested_x[T](s Scale, xs []T) []T {
	return xs.filter(|a| xs.any(|b| s.of(a) < s.of(b)))
}

fn nested_it_x[T](s Scale, xs []T) []T {
	return xs.filter(|it| xs.map(|a| s.of(a)).any(|b| s.of(it) < b))
}

fn main() {
	s := Scale{2}
	ints := [1, 3, 2]
	floats := [1.0, 3.0, 2.0]
	println(sorted_x(s, ints))
	println(sorted_x(s, floats))
	println(sorted_back_x(s, ints))
	println(sorted_back_x(s, floats))
	println(swapped_x(s, ints))
	println(swapped_x(s, floats))
	println(mapped_x(s, ints))
	println(mapped_x(s, floats))
	println(named_x(s, ints))
	println(named_x(s, floats))
	println(of_a_function_x(s, ints))
	println(of_a_function_x(s, floats))
	println(filtered_x(s, ints))
	println(filtered_x(s, floats))
	println(any_of_x(s, ints))
	println(any_of_x(s, floats))
	println(all_of_x(s, ints))
	println(all_of_x(s, floats))
	println(counted_x(s, ints))
	println(counted_x(s, floats))
	println(nested_x(s, ints))
	println(nested_x(s, floats))
	println(nested_it_x(s, ints))
	println(nested_it_x(s, floats))
}
