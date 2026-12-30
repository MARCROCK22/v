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
	m := {
		'k': 'v'
	}
	return may(m)?['k']
}

fn sr() !string {
	m := {
		'k': 'v'
	}
	return res(m)!['k']
}

fn main() {
	println(same('w'))
	println(may('w') or { '' })
	println(res('w') or { '' })
	println(so() or { 'none' })
	println(sr() or { 'err' })
}
