fn show[T](x T) string {
	return T.name
}

type Val = int | string | []int

fn text[T](x T) string {
	return '${T.name}=${x}'
}

fn main() {
	mut all := [Val(1), Val('a'), Val([2])]
	for mut v in all {
		if mut v is int {
			v++
			println(text(v) + ' ' + text(dump(v)))
		}
		match mut v {
			string { println(text(v) + ' ' + text(dump(v))) }
			[]int { println(text(v) + ' ' + text(dump(v))) }
			else { println(show(v)) }
		}
	}
}
