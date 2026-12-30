fn twice[T](x T) []T {
	return [x, x]
}

fn keep[X](x X) X {
	return x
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
	println(results(1.5))
	println(results(true))
}
