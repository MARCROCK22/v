type Num = f64 | int

fn made[T Num](x T) map[string]T {
	return {
		'k': x
	}
}

struct Job[T] {
mut:
	t thread map[string]T
}

fn run[T Num](x T) map[string]T {
	mut job := Job[T]{
		t: spawn made[T](x)
	}
	job.t.wait()
	job.t = spawn made[T](x)
	return job.t.wait()
}

fn main() {
	println(run(1))
	println(run(1.5))
}
