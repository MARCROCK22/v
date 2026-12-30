module other

const limit = 2
const word = 'other'
const nums = [2, 3]

pub struct D {
pub:
	n int    = limit
	s string = word
	a []int  = nums
	l int    = nums.len
	k int    = limit + 1
}

@[params]
pub struct P {
pub:
	n int = limit
	s string = word + '!'
}

pub const sum = limit + nums[1]

pub const table = [limit, limit + 1]

pub fn gen[T](x T) string {
	mut s := '${x} ${limit} ${word} ${nums} ${nums.len}'
	for v in nums {
		s += ' ${v}'
	}
	return s
}

pub fn fields[T]() string {
	mut s := ''
	$for f in T.fields {
		s += '${f.name}${limit}${word.len} '
	}
	return s
}

pub fn opt(p P) string {
	return '${p.n} ${p.s}'
}

pub struct Box[T] {
pub:
	v T
	n int = limit
	s string = word
}

pub fn (b Box[T]) get() string {
	return '${b.n} ${b.s} ${limit}'
}

pub fn arr() [limit]int {
	return [limit]int{init: index + limit}
}
