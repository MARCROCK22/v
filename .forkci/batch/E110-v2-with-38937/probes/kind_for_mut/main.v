fn first() int {
	return 3
}

struct Box {
	n int = first()
}

fn main() {
	mut list := [1, 2]
	for mut first in list {
		first *= 2
	}
	println(list)
	mut sum := 0
	for first in list {
		sum += first
	}
	println(sum)
	numbers := {
		'k': Box{}.n
	}
	for key, first in numbers {
		println('${key} ${first}')
	}
}
