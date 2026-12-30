fn kind[T](x T) string {
	return T.name
}

fn show[T](x T) string {
	return '${T.name}: ${x}'
}

fn same[T](a T, b T) string {
	return T.name
}

fn count[T](x T, list []T) string {
	return '${T.name} ${list.len}'
}

fn turned[T](list []T, x T) string {
	return '${T.name} ${list.len}'
}

fn text_of[T](x T, f fn (T) string) string {
	return '${T.name} ${typeof(f).name.len > 0}'
}

fn or_zero(n ?int) string {
	return 'n${n or { 0 }}'
}

fn run[T](o ?[]T, f fn (?T) string) {
	if o != none {
		println(text_of(o[0], f))
	}
}

fn main() {
	run(?[]int([5]), or_zero)
}
