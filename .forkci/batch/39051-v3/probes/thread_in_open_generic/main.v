struct Job[T] {
	handle thread []T
	name   string
}

fn twice[T](x T) []T {
	return [x, x]
}

fn keep[X](x X) X {
	return x
}

fn job[T](x T) Job[T] {
	t := keep(spawn twice[T](x))
	return Job[T]{t, 'job'}
}

fn results[T](x T) []T {
	mut handles := keep([spawn twice[T](x)])
	handles << spawn twice[T](x)
	mut all := []T{}
	for h in handles {
		all << h.wait()
	}
	return all
}

fn main() {
	println(job('a').handle.wait())
	println(job(3).handle.wait())
	println(results(1.5))
	println(results(true))
}
