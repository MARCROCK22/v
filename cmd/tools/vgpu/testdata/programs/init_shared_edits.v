struct St {
	x int
	y u8
	s string
}

fn case_0() {
	mut a := []int{}
	a << 1
	println(a.cap)
	mut b := unsafe { a }
	b.insert(0, 5)
	println(a)
	println(b.cap)
}

fn case_1() {
	mut a := []int{len: 2, cap: 8}
	mut b := unsafe { a }
	b.insert(1, 5)
	println(a)
	b << 7
	println(b.cap)
	b[0] = 3
	println(a)
}

fn case_2() {
	mut a := []int{len: 2, cap: 8}
	mut b := unsafe { a }
	b.prepend(5)
	println(a)
	println(b.cap)
}

fn case_3() {
	mut a := []int{len: 3, cap: 8, init: index}
	mut b := unsafe { a }
	b.delete(0)
	println(a)
	println(b.cap)
}

fn case_4() {
	mut a := []int{len: 3, cap: 8, init: index}
	mut b := unsafe { a }
	b << [7, 8]
	b[0] = 9
	println(a)
	println(b.cap)
}

fn case_5() {
	mut a := []int{len: 3, cap: 8, init: index}
	mut b := unsafe { a }
	b.insert(1, [7, 8])
	println(a)
	println(b.cap)
	println(b)
}

fn case_6() {
	mut a := []int{len: 3, cap: 3, init: index}
	a.insert(1, 4)
	println(a.cap)
	a.insert(1, [4, 5, 6, 7])
	println(a.cap)
	a.prepend([1, 2])
	println(a.cap)
}

fn case_7() {
	mut a := []int{len: 3, cap: 8, init: index}
	mut b := unsafe { a }
	println(b.pop())
	b << 77
	println(a)
}

fn case_8() {
	mut a := []int{len: 3, cap: 8, init: index}
	mut b := unsafe { a }
	b.delete_many(0, 2)
	println(a)
	println(b)
	println(b.cap)
	b.trim(0)
	println(b.cap)
	b.clear()
	println(b.cap)
}

fn case_9() {
	mut a := ['a', 'b', 'c']
	mut b := unsafe { a }
	b.delete(0)
	println(a)
	println(b)
}

fn case_10() {
	mut a := []u8{len: 5, cap: 9, init: u8(index)}
	mut b := unsafe { a }
	b.insert(2, 77)
	println(a)
	b.insert(1, [u8(9), 8])
	println(a)
	println(b)
	b.delete_many(1, 3)
	println(a)
	println(b)
}

fn case_11() {
	mut a := [St{1, 2, 'q'}, St{3, 4, 'r'}, St{5, 6, 's'}]
	a.insert(1, St{7, 8, 't'})
	a.prepend(St{9, 8, 'u'})
	println(a)
	a.delete(1)
	a.insert(2, [St{1, 1, 'v'}, St{1, 2, 'w'}])
	println(a)
}

fn case_12() {
	mut a := [1, 2, 3, 4, 5]
	s := unsafe { a[1..3] }
	a.delete(1)
	println(a)
	println(a.cap)
	println(s)
	mut t := unsafe { a[..2] }
	t.insert(1, 8)
	println(t)
	println(t.cap)
	println(a)
	a.insert(0, 5)
	println(a.cap)
	println(t)
}

fn case_13() {
	mut a := [1, 2, 3]
	s := unsafe { a[..] }
	a.delete_many(0, 0)
	println(a.cap)
	a[0] = 7
	println(s)
	a.delete_many(0, 3)
	println(a)
	println(a.cap)
}

fn case_14() {
	mut a := [1, 2, 3]
	a.insert(1, a)
	println(a)
	mut b := []int{len: 3, cap: 20, init: index}
	b.insert(1, b)
	println(b)
	b.prepend(b)
	println(b)
	b << b
	println(b)
}

fn case_15() {
	mut a := [[1, 2]!, [3, 4]!]
	a.insert(1, [5, 6]!)
	a.prepend([7, 8]!)
	a.delete(1)
	a[0][0] = 3
	println(a)
}

fn case_16() {
	mut a := [[1, 2], [3, 4]]
	x := [5, 6]
	a.insert(1, x)
	a.delete(0)
	a[0][0] = 1
	println(a)
	println(x)
}

fn case_17() {
	mut a := []string{}
	for i in 0 .. 5 { a.insert(0, '${i}') }
	println(a)
	println(a.cap)
	for a.len > 0 { a.delete(a.len / 2) }
	println(a)
	println(a.cap)
}

fn case_18() {
	mut a := [1.5, 2.5]
	a.insert(1, 3)
	a.delete_last()
	println(a)
	mut r := [`a`, `b`]
	r.prepend(`c`)
	r.delete(1)
	println(r)
}

fn case_19() {
	mut a := [[1], [2]]
	mut b := unsafe { a }
	b.delete(0)
	println(a)
}

fn main() {
	case_0()
	case_1()
	case_2()
	case_3()
	case_4()
	case_5()
	case_6()
	case_7()
	case_8()
	case_9()
	case_10()
	case_11()
	case_12()
	case_13()
	case_14()
	case_15()
	case_16()
	case_17()
	case_18()
	case_19()
}
