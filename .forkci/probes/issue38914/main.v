fn show[T](x T) string {
	return '${T.name}:${x}'
}

fn main() {
	mut arr := [1, 2]
	for mut x in arr {
		println(show(x))
	}
	for i, mut x in arr {
		x += i
		println(show(x))
	}
	mut m := {
		'a': 1
	}
	for _, mut v in m {
		println(show(v))
	}
}
