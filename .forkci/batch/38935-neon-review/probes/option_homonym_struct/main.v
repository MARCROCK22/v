import other

struct Plain {
	s string
}

fn (p Plain) str() string {
	return 'main plain ${p.s}'
}

fn main() {
	println('${other.maybe_plain(true)}')
	x := other.maybe_plain(true)
	println('${x}')
	println(x)
	println(other.maybe_plain(true))
	println(Plain{'x'})
}
