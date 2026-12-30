fn same[T](x T) T {
	return x
}

fn give[T](x T) !T {
	return x
}

fn run() !string {
	names := ['a', 'b', 'c']
	return give(names)![0..2].join('-')
}

fn main() {
	println(run() or { 'failed' })
}
