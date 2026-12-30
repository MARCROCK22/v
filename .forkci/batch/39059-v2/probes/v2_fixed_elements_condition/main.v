fn kind[T](x T, rest ...string) string {
	$if rest is []string {
		return '${T.name} ${rest.len}'
	} $else {
		$compile_error('not a list')
	}
	return ''
}

fn main() {
	println(kind(1, 'a', 'b'))
}
