struct Counter {
mut:
	calls int
}

struct Watch {
	ids [3]int
}

fn make_arr(mut c Counter) [3]int {
	c.calls++
	return [7, 8, 7]!
}

fn (mut c Counter) make_watch() Watch {
	c.calls++
	return Watch{
		ids: [11, 22, 11]!
	}
}

fn make_val(mut c Counter) int {
	c.calls++
	return 8
}

fn main() {
	mut c := Counter{}
	println(make_arr(mut c).index(8))
	println(c.calls)
	println(make_arr(mut c).last_index(7))
	println(c.calls)
	println(make_arr(mut c).contains(8))
	println(c.calls)
	println(c.make_watch().ids.last_index(11))
	println(c.calls)
	println(make_arr(mut c).index(make_val(mut c)))
	println(c.calls)
}
