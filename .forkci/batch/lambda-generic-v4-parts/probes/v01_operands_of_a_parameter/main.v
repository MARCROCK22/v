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

fn each[A, B](values []A, f fn (A) B) []B {
	mut out := []B{}
	for value in values {
		out << f(value)
	}
	return out
}

fn masked_x[T](s Scale, xs []T) []int {
	return each(xs, |x| s.of(x & 1))
}

fn masked_kind[T](xs []T) []string {
	return each(xs, |x| kind(x & 1))
}

fn plus_x[T](s Scale, xs []T) []int {
	return each(xs, |x| s.of(x + 1))
}

fn plus_kind[T](xs []T) []string {
	return each(xs, |x| kind(x + 1))
}

fn before_x[T](s Scale, xs []T) []int {
	return each(xs, |x| s.of(1 + x))
}

fn before_kind[T](xs []T) []string {
	return each(xs, |x| kind(1 + x))
}

fn times_x[T](s Scale, xs []T) []int {
	return each(xs, |x| s.of(x * x))
}

fn times_kind[T](xs []T) []string {
	return each(xs, |x| kind(x * x))
}

fn negated_x[T](s Scale, xs []T) []int {
	return each(xs, |x| s.of(-x))
}

fn negated_kind[T](xs []T) []string {
	return each(xs, |x| kind(-x))
}

fn shifted_x[T](s Scale, xs []T) []int {
	return each(xs, |x| s.of(x << 1))
}

fn shifted_kind[T](xs []T) []string {
	return each(xs, |x| kind(x << 1))
}

fn in_brackets_x[T](s Scale, xs []T) []int {
	return each(xs, |x| s.of((x)))
}

fn in_brackets_kind[T](xs []T) []string {
	return each(xs, |x| kind((x)))
}

fn nested_x[T](s Scale, xs []T) []int {
	return each(xs, |x| s.of((x + 1) * 2))
}

fn nested_kind[T](xs []T) []string {
	return each(xs, |x| kind((x + 1) * 2))
}

fn chosen_x[T](s Scale, xs []T) []int {
	return each(xs, |x| s.of(if x > 2 { x } else { 0 }))
}

fn chosen_kind[T](xs []T) []string {
	return each(xs, |x| kind(if x > 2 { x } else { 0 }))
}

fn compared_kind[T](xs []T) []string {
	return each(xs, |x| kind(x == 2))
}

fn text_kind[T](xs []T) []string {
	return each(xs, |x| kind('${x}'))
}

fn str_call_kind[T](xs []T) []string {
	return each(xs, |x| kind(x.str()))
}

fn listed_kind[T](xs []T) []string {
	return each(xs, |x| kind([x]))
}

fn contained_kind[T](xs []T) []string {
	return each(xs, |x| kind(x in xs))
}

fn length_kind[T](xs []T) []string {
	return each(xs, |x| kind([x].len))
}

fn first_kind[T](xs []T) []string {
	return each(xs, |x| kind([x][0]))
}

fn main() {
	s := Scale{5}
	xs := [2, 3]
	println(masked_x(s, xs))
	println(masked_kind(xs))
	println(plus_x(s, xs))
	println(plus_kind(xs))
	println(before_x(s, xs))
	println(before_kind(xs))
	println(times_x(s, xs))
	println(times_kind(xs))
	println(negated_x(s, xs))
	println(negated_kind(xs))
	println(shifted_x(s, xs))
	println(shifted_kind(xs))
	println(in_brackets_x(s, xs))
	println(in_brackets_kind(xs))
	println(nested_x(s, xs))
	println(nested_kind(xs))
	println(chosen_x(s, xs))
	println(chosen_kind(xs))
	println(compared_kind(xs))
	println(text_kind(xs))
	println(str_call_kind(xs))
	println(listed_kind(xs))
	println(contained_kind(xs))
	println(length_kind(xs))
	println(first_kind(xs))
}
