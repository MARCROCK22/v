fn work(n int) []int {
	return []int{len: n, init: index}
}

struct Job {
	name string
	t    thread []int
}

struct Jobs {
mut:
	list []thread []int
}

fn wait_for(t thread []int) []int {
	return t.wait()
}

fn (j Job) result() []int {
	return j.t.wait()
}

fn main() {
	println(wait_for(spawn work(2)))
	j := Job{
		name: 'a'
		t:    spawn work(3)
	}
	println(j.result())
	mut jobs := Jobs{}
	jobs.list << spawn work(1)
	jobs.list << spawn work(2)
	for t in jobs.list {
		println(t.wait())
	}
	mut all := []thread []int{}
	for i in 1 .. 4 {
		all << spawn work(i)
	}
	println(all.wait())
}
