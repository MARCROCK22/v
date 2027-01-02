struct In {
mut:
	a int
}

fn (mut t In) set(k int) {
	t.a = k
}

struct Mid {
	in2 In
}

@[flag]
enum Flags {
	a
	b
}

struct P {
	fl    Flags
	types In
	arr   []In
	mid   Mid
	m     map[string]int
	nums  []int
mut:
	n int
}

fn change(mut x In) {
	x.a++
}

fn t1(mut p P) {
	p.types.set(3)
}

fn t2(mut p P) {
	p.mid.in2.set(4)
}

fn t3(mut p P) {
	p.nums.clear()
}

fn t4(mut p P) {
	change(mut p.types)
}

fn t5(mut p P) {
	p.arr[0].set(4)
}

fn t6(mut p P) {
	p.nums.sort()
}

fn t7(mut p P) {
	p.m.delete('a')
}

fn t8(mut p P) {
	for mut e in p.arr {
		e.a = 2
	}
}

fn t9() {
	mut p := P{}
	p.types.set(9)
	println(p.types.a)
}

fn change_list(mut p P) int {
	p.nums.insert(0, 9)
	p.nums.prepend(8)
	p.nums.delete(1)
	p.nums.trim(3)
	for mut e in p.nums {
		e *= 2
	}
	last := p.nums.pop()
	p.nums.reverse_in_place()
	return last
}

fn main() {
	mut p := P{
		arr:  [In{}]
		nums: [3, 2, 1]
		m:    {
			'a': 1
		}
	}
	t1(mut p)
	println(p)
	t2(mut p)
	println(p)
	t4(mut p)
	println(p)
	t5(mut p)
	println(p)
	t6(mut p)
	println(p)
	println(change_list(mut p))
	println(p)
	mut list := [p]
	list[0].types.set(33)
	println(list)
	t7(mut p)
	println(p)
	t8(mut p)
	println(p)
	t3(mut p)
	println(p)
	t9()
	p.fl.set(.b)
	p.fl.toggle(.a)
	println(p.fl)
	mut q := P{
		m: {
			'b': 2
		}
	}
	q.m.clear()
	println(q)
}
