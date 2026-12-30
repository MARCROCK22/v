fn give[T](x T) !T {
	return x
}

fn run() ! {
	names := ['a', 'b', 'c']
	println('${give(names)![1..]}')
}

fn main() {
	run() or { panic(err) }
}
