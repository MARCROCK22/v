const queue = chan int{cap: 2}
const n = u8(200)
const back = u64(n + n) + 1

fn test_a() {
	queue <- 1
	x := <-queue
	assert x == 1
	assert back == 145
}
