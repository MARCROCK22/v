type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

type Tag = string

fn (t Tag) str() string {
	return '#' + string(t)
}

type Tags = []Tag

fn (ts Tags) str() string {
	return 'custom(${ts.len})'
}

fn get_tags() Tags {
	return Tags([Tag('a'), Tag('b')])
}

fn show_generic[T](x T) string {
	return '${x} | ${x.str()}'
}

interface IdSource {
	ids() []Id
}

struct Impl {}

fn (im Impl) ids() []Id {
	return [Id(1), Id(2)]
}

fn use_iface(s IdSource) {
	println(s.ids())
	println('${s.ids()}')
	println(s.ids().str())
}

fn main() {
	ts := get_tags()
	println('${ts} | ${ts.str()}')
	println('${get_tags()} | ${get_tags().str()}')
	println(show_generic(ts))
	use_iface(Impl{})
}
