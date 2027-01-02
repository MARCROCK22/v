import time

type Any = string | time.Duration

struct Wait {
	limit ?time.Duration
}

fn main() {
	a := Any(time.second)
	println(a)
	if a is time.Duration {
		println(a)
		println(a.milliseconds())
	}
	w := Wait{
		limit: 2 * time.second
	}
	if w.limit != none {
		println(w.limit)
		println(w.limit.str())
		println(w.limit.milliseconds())
		println(i64(w.limit))
	}
	o := ?time.Duration(time.millisecond)
	if o != none {
		println('${o} ${o.str()} ${o > 5}')
	}
}
