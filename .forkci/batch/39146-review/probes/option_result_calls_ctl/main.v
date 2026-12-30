const take = take_one
const need = need_one

fn take_one(mut l []int) ?int {
	if l.len == 0 {
		return none
	}
	return l.pop()
}

fn need_one(mut l []int) !int {
	return take_one(mut l) or { error('empty') }
}

fn main() {
	mut l := [1, 2, 3]
	if v := take_one(mut l) {
		println(v)
	}
	println(need(mut l) or { -1 })
	println(take_one(mut l) or { -1 })
	println(take_one(mut l) or { -1 })
	need(mut l) or { println(err) }
}
