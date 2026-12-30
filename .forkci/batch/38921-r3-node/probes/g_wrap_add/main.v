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
	a := ['a', 'b']
	return may(a)?[0] + may(a)?[1]
}

fn sr[T](x T) !string {
	a := ['a', 'b']
	return res(a)![0] + res(a)![1]
}

fn main() {
	println(same('w'))
	println(may('w') or { '' })
	println(res('w') or { '' })
	println(so(1.5) or { 'none' })
	println(sr(1.5) or { 'err' })
}
