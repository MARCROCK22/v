fn text[T](mut a []T) string {
	return a.str()
}

fn any_text[T](mut a T) string {
	return a.str()
}

fn main() {
	mut a := [1, 2]
	println(text(mut a))
	println(any_text(mut a))
	mut s := ['a']
	println(text(mut s))
	mut f := [1, 2]!
	println(any_text(mut f))
}
