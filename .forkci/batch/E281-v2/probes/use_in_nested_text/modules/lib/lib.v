module lib

pub fn used() int {
	return 1
}

fn same(s string) string {
	return s
}

pub fn first[T](x T) string {
	return '${same('${@LOCATION}')}'
}
