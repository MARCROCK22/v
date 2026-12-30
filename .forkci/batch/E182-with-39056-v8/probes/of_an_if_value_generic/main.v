struct Host {
	offset int
}

fn (h Host) tagged[T](x T) string {
	return '${h.offset}:${x}:${T.name}'
}

fn (h Host) kind[T]() string {
	return '${h.offset}/${T.name}'
}

fn (h Host) plain(x int) string {
	return '${h.offset}-${x}'
}

type Any = Host | int

struct Slot {
	host Host
}

fn made(n int) Host {
	println('made')
	return Host{n}
}

fn maybe(ok bool) !Host {
	println('maybe')
	return if ok { Host{2} } else { error('no') }
}

fn run[A](k int, a A) {
	hosts := [Host{2}, Host{3}]
	by_name := {
		'b': Host{2}
	}
	boxed := Any(Host{2})
	slot := Slot{
		host: Host{2}
	}
	ptr := &hosts[0]
	println('${hosts.len} ${by_name.len} ${boxed is Host} ${slot.host.offset} ${ptr.offset}')
	f := (if k == 0 { hosts[0] } else { Host{9} }).tagged[A]
	println(f(a))
	println(f(a))
}

fn main() {
	run(0, 5)
	run(0, 's')
}
