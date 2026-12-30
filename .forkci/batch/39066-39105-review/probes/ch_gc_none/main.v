const q = chan []int{cap: 64}

fn main() {
	for i in 0 .. 64 {
		q <- []int{len: 100, init: i}
	}
	mut n := 0
	for i in 0 .. 20000 {
		n += []int{len: 200, init: i}.len
	}
	gc_collect()
	mut sum := 0
	for _ in 0 .. 64 {
		x := <-q
		sum += x[99]
	}
	println(n)
	println(sum)
}
