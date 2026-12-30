struct Log {
mut:
	lines []string
}

fn (mut l Log) add[T](list ...T) {
	for x in list {
		l.lines << '${x}'
	}
}

fn main() {
	mut l := Log{}
	l.add(1, 2)
	l.add('a')
	println(l.lines)
}
