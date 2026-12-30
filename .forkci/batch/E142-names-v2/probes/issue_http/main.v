import net.http
import os

struct Plus {
	call fn (int) int = fn (n int) int {
		return n + 1
	}
}

struct Times {
	call fn (int) int = fn (n int) int {
		return n * 100
	}
}

fn plus() int {
	value := Plus{}
	return value.call(5)
}

fn times() int {
	value := Times{}
	return value.call(5)
}

fn main() {
	if os.args.len > 9 {
		println(http.get(os.args[1])!.body)
	}
	println(plus())
	println(times())
}
