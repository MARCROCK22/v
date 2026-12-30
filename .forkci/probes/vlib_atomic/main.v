module main

import lib.stdatomic

fn same[T](value T) T {
	return value
}

fn main() {
	shared list := [1]
	c := chan int{cap: 1}
	t := spawn fn (c chan int) {
		c <- 4
	}(c)
	t.wait()
	lock list {
		list << <-c
	}
	rlock list {
		println('${same(stdatomic.next())} ${list.len}')
	}
}
