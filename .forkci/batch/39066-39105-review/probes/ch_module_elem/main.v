import m as other

struct Item {
	a u8
}

const mine = chan Item{cap: 2}
const theirs = chan other.Item{cap: 2}

fn main() {
	mine <- Item{7}
	other.queue <- other.Item{1, 2, 3}
	theirs <- other.Item{4, 5, 6}
	a := <-mine
	b := <-other.queue
	c := <-theirs
	println(a.a)
	println(b.c)
	println(c.c)
}
