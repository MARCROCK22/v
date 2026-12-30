struct Limits {
mut:
	size  int
	sides []int
}

const limits = Limits{
	size: 1
}

fn show(item &Limits) {
	first := chan int{cap: 1}
	second := chan int{cap: 1}
	second <- 4
	select {
		a := <-first {
			limits := unsafe { item }
			println(limits.size + a)
		}
		b := <-second {
			println(limits.size + b)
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
