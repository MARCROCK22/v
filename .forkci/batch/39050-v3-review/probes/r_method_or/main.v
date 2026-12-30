fn give[T](x T) !T {
	return x
}

fn run() ! {
	names := ['a', 'b', 'c']
	println((give(names) or { names }).join('-'))
}

fn main() {
	run() or { panic(err) }
}
