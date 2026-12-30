// https://github.com/vlang/v/issues/39055
// The only generic call of this program is in an operator whose result is the receiver of a method.
struct Amount {
	n int
}

fn same[T](value T) T {
	return value
}

fn (a Amount) + (b Amount) Amount {
	return Amount{same(a.n + b.n)}
}

fn (a Amount) text() string {
	return 'amount ${a.n}'
}

fn test_method_on_the_result_of_an_operator() {
	a := Amount{1}
	b := Amount{2}
	assert (a + b).text() == 'amount 3'
}
