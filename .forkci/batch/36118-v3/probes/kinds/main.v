module main

import lib

struct St {
	n int
}

enum En {
	a
	b
}

type Su = St | f64

type Al = []int

struct Ge[T] {
	z T
}

type Free = []int

fn main() {
	$if st ? {
		println('st ${lib.tests(St{ n: 1 })} ${lib.unwrap(St{ n: 1 }).n} ${lib.clo(St{ n: 1 }, fn (s St) string { return s.n.str() })}')
	}
	$if en ? {
		println('en ${lib.tests(En.b)} ${lib.unwrap(En.b)} ${lib.clo(En.b, fn (s En) string { return s.str() })}')
	}
	$if su ? {
		println('su ${lib.tests(Su(1.5))} ${lib.unwrap(Su(1.5))} ${lib.clo(Su(1.5), fn (s Su) string { return s.str() })}')
	}
	$if al ? {
		println('al ${lib.tests(Al([1]))} ${lib.unwrap(Al([1]))} ${lib.clo(Al([1]), fn (s Al) string { return s.str() })}')
	}
	$if free ? {
		println('free ${lib.tests(Free([1]))} ${lib.unwrap(Free([1]))} ${lib.clo(Free([1]), fn (s Free) string { return s.str() })}')
	}
	$if ge ? {
		println('ge ${lib.tests(Ge[int]{ z: 4 })} ${lib.unwrap(Ge[int]{ z: 4 }).z} ${lib.clo(Ge[int]{ z: 4 }, fn (s Ge[int]) string { return s.z.str() })}')
	}
	$if fx ? {
		println('fx ${lib.tests([St{ n: 1 }]!)} ${lib.unwrap([St{ n: 1 }]!)[0].n}')
	}
	println('libst ${lib.tests(lib.St{})} ${lib.tests(lib.En.x)}')
}
