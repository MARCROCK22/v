struct Limits {
mut:
	size  int
	sides []int
}

const limits = Limits{
	size: 1
}

fn show(item &Limits) {
	shared state := Limits{
		size: 3
	}
	rlock state {
		limits := state.size
		println(limits)
	}
	println(limits.size + item.size)
	ch := chan int{cap: 1}
	ch <- 4
	select {
		received := <-ch {
			limits := received
			println(limits)
		}
	}
	println(limits.size)
}

fn main() {
	own := Limits{
		size: 5
	}
	show(&own)
}
