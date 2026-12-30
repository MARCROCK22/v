fn conv[T](value T, name string) string {
	return name + value.str()
}

@[if debug ?]
@[inline]
fn trace(msg string) {
	println(msg)
}

fn main() {
	$for param in conv.params {
		println(param.name)
	}
	$for attr in trace.attributes {
		println(attr.name)
	}
	$for param in trace.params {
		println(param.name)
	}
	trace('x')
	println(conv(1, 'a'))
}
