struct Limits {
mut:
	size  int
	sides []int
}

const limits = Limits{
	size: 1
}

fn show(item &Limits) {
	ch := chan int{cap: 1}
	select {
		number := <-ch {
			limits := unsafe { item }
			println(limits.size + number)
		}
		else {
			println(limits.size)
		}
	}
	println(limits.size + 10)
}

fn main() {
	own := Limits{
		size: 5
	}
	show(&own)
}
