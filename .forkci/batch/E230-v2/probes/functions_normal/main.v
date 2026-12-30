struct Limits {
mut:
	size  int
	sides []int
}

fn count() int {
	return 4
}

fn join_parts(parts ...string) string {
	return parts.join('|')
}

fn show(item &Limits) {
	{
		count := 'text'
		println(count.len + item.size)
	}
	println(count())
	if item.size == 5 {
		join_parts := fn (a string, b string) string {
			return a + ':' + b
		}
		println(join_parts('x', 'y'))
	}
	println(join_parts('a', 'b', 'c'))
	call := count
	println(call())
}

fn main() {
	own := Limits{
		size: 5
	}
	show(&own)
}
