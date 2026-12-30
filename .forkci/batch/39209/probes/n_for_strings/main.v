fn main() {
	$for part in 'users/:id/posts'.split('/') {
		$if part[0..1] == ':' {
			println('${part} equal')
		}
		$if part[0..1] in ['p'] {
			println('${part} in')
		}
	}
}
