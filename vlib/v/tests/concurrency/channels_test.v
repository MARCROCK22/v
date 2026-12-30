import time

struct St1 {
	val     int = 5
	another chan f64
}

fn fn1(c chan St1) string {
	println('1')
	println(c)
	x := <-c
	println(x)
	return x.str()
}

fn test_printing_of_channels() {
	ch := chan St1{cap: 10}
	fch := chan f64{cap: 100}
	ch <- St1{
		val:     1000
		another: fch
	}
	res := (spawn fn1(ch)).wait()
	println(res)
	println(ch)
	assert res.str().contains('another: chan f64{\n        cap: 100, closed: false\n    }')
	assert ch.str() == 'chan St1{\n    cap: 10, closed: false\n}'
	assert fch.str() == 'chan f64{\n    cap: 100, closed: false\n}'
	fch.close()
	assert fch.str() == 'chan f64{\n    cap: 100, closed: true\n}'
}

type Jobs = chan int
type SharedJobs = Jobs

struct Worker {
	jobs    Jobs
	results Jobs = Jobs{
		cap: 3
	}
}

fn capacity(ch chan int) int {
	return ch.cap
}

fn new_jobs(size int) Jobs {
	return Jobs{
		cap: size
	}
}

// https://github.com/vlang/v/issues/39117
fn test_literal_of_an_alias_of_a_channel() {
	jobs := Jobs{
		cap: 1
	}
	jobs <- 5
	first := <-jobs
	assert first == 5
	assert capacity(jobs) == 1
	assert capacity(Jobs{}) == 0
	assert capacity(new_jobs(2)) == 2
	shared_jobs := SharedJobs{
		cap: 4
	}
	assert capacity(shared_jobs) == 4
	worker := Worker{
		jobs: Jobs{
			cap: 6
		}
	}
	assert capacity(worker.jobs) == 6
	assert capacity(worker.results) == 3
	list := [new_jobs(7), Jobs{}]
	assert capacity(list[0]) == 7
	assert capacity(list[1]) == 0
}

struct Aa {}

struct Ab {}

type As = Aa | Ab

fn func(ch chan As) {
	ch <- Aa{}
}

fn test_chan_of_sumtype() {
	a := chan As{}
	spawn func(a)
	ret := <-a
	println(ret)
	assert '${ret}' == 'As(Aa{})'
}

struct Iter[T] {
	item chan T
}

fn new_iter[T](ch chan T) Iter[T] {
	return Iter[T]{
		item: ch
	}
}

fn (self Iter[T]) next() ?T {
	self.item.close()
	ch := <-self.item or { return none }
	return ch
}

fn test_channel_with_or_block() {
	ch := chan int{}
	iter := new_iter[int](ch)
	ret := iter.next() or {
		assert true
		return
	}
	println(ret)
	assert false
}

fn test_closed_channel_returns_zero_value_struct() {
	ch := chan time.Time{}
	ch.close()
	got := <-ch
	assert got == time.Time{}
	assert got.str() == '0000-00-00 00:00:00'
}

struct ChannelOwner {
	jobs chan int
}

const buffered_channel = chan int{cap: 2}
const unbuffered_channel = chan string{}
const channel_owner = ChannelOwner{
	jobs: chan int{cap: 1}
}
const channel_list = [chan int{cap: 1}, chan int{cap: 3}]!

// https://github.com/vlang/v/issues/39066
fn test_channels_in_constants() {
	buffered_channel <- 1
	buffered_channel <- 2
	assert buffered_channel.cap == 2
	assert buffered_channel.len == 2
	first := <-buffered_channel
	second := <-buffered_channel
	assert first == 1
	assert second == 2

	sender := spawn fn () {
		unbuffered_channel <- 'text'
	}()
	text := <-unbuffered_channel
	sender.wait()
	assert text == 'text'

	jobs := channel_owner.jobs
	jobs <- 3
	job := <-jobs
	assert job == 3
	assert channel_list[0].cap == 1
	assert channel_list[1].cap == 3
}
