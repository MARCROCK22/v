struct Holder[T] {
mut:
	value T
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

fn (h Holder[T]) kind[U]() string {
	return '${T.name},${U.name}'
}

type Boxed[T] = Holder[T]

fn try_make(ok bool) !Boxed[string] {
	if !ok {
		return error('no')
	}
	return Boxed[string]{}
}

fn show() !string {
	return try_make(true)!.kind[int]()
}

fn main() {
	x := (try_make(false) or { Boxed[string]{} }).kind[bool]()
	println(x)
	println(show() or { 'error' })
}
