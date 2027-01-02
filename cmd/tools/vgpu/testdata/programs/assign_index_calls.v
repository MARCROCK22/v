struct N {
	k int
	s string
}

struct A {
mut:
	nodes []N
	nums  []int
	m     map[string]int
	t     string
	g     [3]int
}

fn add(mut a A, k int) int {
	a.nodes << N{k, 'x${k}'}
	a.nums << k
	return a.nodes.len - 1
}

fn grow(mut l []int, k int) int {
	l << k
	return l.len - 1
}

fn swap(mut a A) int {
	a.nums = [70, 80, 90]
	a.t = 'changed'
	a.g[1] = 55
	a.m = {
		'a': 99
	}
	return 1
}

fn key(mut a A) string {
	a.m = {
		'a': 77
	}
	return 'a'
}

fn show(n N, k int) {
	println('${n.k} ${k}')
}

fn id(x int) int {
	return x
}

fn main() {
	mut a := A{}
	println(a.nodes[add(mut a, 5)].k)
	println(a.nodes[int(add(mut a, 6))].s)
	show(a.nodes[add(mut a, 7)], 1)
	n := a.nodes[add(mut a, 8)]
	println(n)
	println(a.nums[add(mut a, 9)])
	x := a.nums[add(mut a, 10)] + 1
	println(x)
	mut l := [1]
	println(l[grow(mut l, 5)])
	y := l[grow(mut l, 6)]
	println(y)
	println(l[id(grow(mut l, 8))])
	z := l[grow(mut l, 7)] + l[grow(mut l, 9)]
	println(z)
	println(a.nums[swap(mut a)])
	a.nums = [1, 2, 3]
	w := a.nums[swap(mut a)]
	println(w)
	a.t = 'before'
	println(a.t[swap(mut a)])
	a.t = 'before'
	a.g[1] = 3
	println(a.g[swap(mut a)])
	a.m['a'] = 1
	println(a.m[key(mut a)])
	a.nums = [1, 2, 3]
	println(a.nums[swap(mut a)..])
	a.nums = [1, 2, 3]
	println(a.nums[..swap(mut a) + 1])
	a.nums = [1, 2, 3]
	if a.nums[swap(mut a)] == 80 {
		println('new')
	} else {
		println('old')
	}
	a.nums = [1, 2, 3]
	r := a.nums[swap(mut a)] or { 0 }
	println(r)
}
