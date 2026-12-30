fn first() int {
	return 3
}

struct Box {
	n int = first()
}

struct Counter {
mut:
	n int
}

fn (mut c Counter) add() {
	c.n++
}

fn set(mut n int) {
	n = 5
}

fn main() {
	mut n := 1
	unsafe {
		first := &n
		*first = 5
	}
	println(n)
	mut first := Counter{5}
	first.add()
	println('${first.n} ${Box{}.n}')
	{
		mut list := [1, 2]!
		{
			mut first_item := &list[0]
			unsafe {
				*first_item = 9
			}
		}
		println(list)
	}
}
