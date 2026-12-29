struct Point {
	x int
}

fn (p Point) label() string {
	return 'x=${p.x}'
}

fn same[T](x T) T {
	return x
}

fn first[T](list []T) T {
	return list[0]
}

fn text(s string) string {
	return s
}

fn show[T](x T) string {
	return text(same(x).str())
}

fn show_explicit[T](x T) string {
	return text(same[T](x).str())
}

fn show_interpolated[T](x T) string {
	return text('${same(x)}')
}

fn show_nested[T](x T) string {
	return text(same(first([x])).str())
}

fn show_label[T](x T) string {
	return text(same(x).label())
}

fn test_the_receiver_does_not_get_the_type_that_the_result_has() {
	// The `string` instances have to exist: they were called for every `T`.
	assert show('s') == 's'
	assert show(1.5) == '1.5'
	assert show(7) == '7'
	assert show(true) == 'true'
	assert show_explicit('s') == 's'
	assert show_explicit(1.5) == '1.5'
	assert show_interpolated('s') == 's'
	assert show_interpolated(1.5) == '1.5'
	assert show_nested('s') == 's'
	assert show_nested(1.5) == '1.5'
	assert show_label(Point{3}) == 'x=3'
}
