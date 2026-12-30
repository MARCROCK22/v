type Value = int | string

fn same[T](x T) T {
	return x
}

fn show(v Value) string {
	return match v {
		int { 'int ${v}' }
		string { 'string ${v}' }
	}
}

fn r[T](x T) string {
	n := 5
	return show(same(n))
}

fn main() {
	assert show(same(Value('a'))) == 'string a'
	n := 6
	assert same(n) == 6
	println(r(1.5))
}
