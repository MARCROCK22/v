import json
import os

struct User {
	name string
	age  int
}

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
	user := json.decode(User, '{"name": "a", "age": 5}')!
	println(json.encode(user))
	println(os.args.len)
	println(plus())
	println(times())
}
