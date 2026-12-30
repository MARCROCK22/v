fn same[T](x T) T {
	return x
}

fn need(s string) string {
	return s
}

struct Rec {
	s string
}

fn (r Rec) name() string {
	return r.s
}

fn may[T](x T) ?T {
	return x
}

fn res[T](x T) !T {
	return x
}

fn so() ?string {
	a := ['a', 'b']
	return same(a)[0]
}

fn sr() !string {
	a := ['a', 'b']
	return same(a)[0]
}

fn main() {
	println(same('w'))
	println(may('w') or { '' })
	println(res('w') or { '' })
	println(so() or { 'none' })
	println(sr() or { 'err' })
}
