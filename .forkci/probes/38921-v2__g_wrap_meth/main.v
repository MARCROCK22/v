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

fn so[T](x T) ?string {
	r := Rec{'q'}
	return may(r)?.name()
}

fn sr[T](x T) !string {
	r := Rec{'q'}
	return res(r)!.name()
}

fn main() {
	println(same('w'))
	println(may('w') or { '' })
	println(res('w') or { '' })
	println(so(1.5) or { 'none' })
	println(sr(1.5) or { 'err' })
}
