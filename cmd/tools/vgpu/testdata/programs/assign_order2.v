struct Leaf {
mut:
	n int
	a []int
	f [3]int
}

struct In {
mut:
	m  map[string]int
	ms map[string]string
	mm map[string]map[string]int
	im map[string]Leaf
	f  [3]int
	a  []int
	n  int
}

struct X {
mut:
	fixed [3]int
	arr   []int
	ins   []In
	fins  [3]In
	mi    map[string]In
	af    [][3]int
	ff    [2][3]int
	ma    map[string][]int
	mm    map[string]map[string]int
	sf    [3]string
	sa    []string
	rf    &In = unsafe { nil }
}

fn say(s string, n int) int {
	print(s + ' ')
	return n
}

fn key(s string) string {
	print(s + ' ')
	return s
}

fn (mut x X) step(s string) int {
	print(s + ' ')
	x.ins[1].n++
	return x.ins[1].n
}

fn plain(mut x X) {
	x.fixed[say('i', 1)] = say('v', 3)
	x.fixed[say('i', 1)] += say('v', 4)
	x.fixed[say('i', 1)]++
	x.arr[say('i', 1)] = say('v', 5)
	x.arr[say('i', 1)] += say('v', 5)
	x.sf[say('i', 2)] = key('v')
	x.sa[say('i', 0)] = key('v')
	println('')
	x.ins[say('i', 1)].f[say('j', 2)] = say('v', 6)
	x.ins[say('i', 1)].f[say('j', 2)] += say('v', 6)
	x.ins[say('i', 1)].a[say('j', 0)] = say('v', 7)
	x.ins[say('i', 1)].n = say('v', 8)
	x.fins[say('i', 1)].f[say('j', 0)] = say('v', 9)
	x.af[say('i', 1)][say('j', 2)] = say('v', 10)
	x.ff[say('i', 1)][say('j', 2)] = say('v', 11)
	x.ff[say('i', 1)][say('j', 2)] -= say('v', 1)
	x.rf.f[say('i', 1)] = say('v', 12)
	println('')
}

fn keys(mut x X) {
	x.ins[say('i', 1)].m[key('k')] = say('v', 1)
	x.ins[say('i', 1)].ms[key('k')] = key('v')
	x.fins[say('i', 1)].m[key('k')] = say('v', 2)
	x.mi[key('k')].m[key('l')] = say('v', 3)
	println('')
	x.mi[key('k')].n = say('v', 4)
	x.mi[key('k')].n += say('v', 4)
	x.mi[key('k')].f[say('i', 1)] = say('v', 5)
	x.mi[key('k')].f[say('i', 1)] += say('v', 5)
	x.mi[key('k')].a << say('v', 6)
	println('')
	x.ins[1].im['k'].n = 1
	x.ins[say('i', 1)].im[key('k')].f[say('j', 2)] = say('v', 7)
	x.ins[say('i', 1)].im[key('k')].f[say('j', 2)] += say('v', 7)
	x.ins[say('i', 1)].im[key('k')].n += say('v', 8)
	x.ins[say('i', 1)].im[key('k')].a << say('v', 9)
	println('')
	x.mm[key('k')][key('l')] = say('v', 1)
	x.mm[key('k')][key('l')] += say('v', 1)
	x.ma[key('k')] << say('v', 2)
	println('')
}

fn main() {
	mut x := X{
		arr: [1, 2]
		ins: [In{ a: [1, 2] }, In{ a: [1, 2] }]
		af:  [[1, 2, 3]!, [1, 2, 3]!]
		sa:  ['a', 'b']
		rf:  &In{}
	}
	plain(mut x)
	keys(mut x)
	mut f := [1, 2, 3]!
	f[say('i', 0)] = say('v', 9)
	f[say('i', 0)] *= say('v', 2)
	mut rows := [[In{}, In{}], [In{}, In{}]]
	rows[say('i', 1)][say('j', 0)].m[key('k')] = say('v', 4)
	println('')
	println(f)
	println(rows[1][0].m)
	// the value changes what the index reads
	x.ins[1].n = 0
	x.fixed[x.ins[1].n] = x.step('v')
	x.ins[1].n = 0
	x.arr[x.ins[1].n] = x.step('v')
	println('')
	println(x)
	mut i := 1
	k := 'k'
	x.ins[i].m[k] += say('v', 5)
	x.ins[i].m[k]++
	i = 0
	x.sf[i] += key('v')
	x.ins[i].mm[k][k] = 3
	println('${x.ins[1].m} ${x.sf} ${x.ins[0].mm}')
}
