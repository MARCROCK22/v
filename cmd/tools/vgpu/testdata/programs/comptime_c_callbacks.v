import os

fn C.qsort(base voidptr, n uint, size uint, cmp voidptr)
fn C.pthread_create(t voidptr, a voidptr, f voidptr, arg voidptr) i32
fn C.pthread_join(t voidptr, r voidptr) i32
fn C.raise(sig i32) i32

type Transform = fn (int) int

type Compare = fn (x &int, y &int) int

const names = ['a', 'b']

const factors = [-1]

struct Holder {
	compare Compare = unsafe { nil }
	data    voidptr
}

struct Count {
mut:
	n int
}

fn sort(mut a []int, compare Compare) {
	a.sort_with_compare(compare)
}

fn take(p voidptr) int {
	f := unsafe { Transform(p) }
	return f(3)
}

fn work(p voidptr) voidptr {
	mut count := unsafe { &Count(p) }
	count.n += names.len
	println(names[1])
	return unsafe { nil }
}

fn sorting() {
	keys := [30, 10, 20]
	mut a := [0, 1, 2]
	C.qsort(a.data, uint(3), uint(8), voidptr(fn (x &int, y &int) int {
		return (*x - *y) * factors[0]
	}))
	println(a)
	C.qsort(a.data, uint(3), uint(8), voidptr(fn [keys] (x &int, y &int) int {
		return keys[*x] - keys[*y]
	}))
	println(a)
	b := a.sorted_with_compare(fn [keys] (x &int, y &int) int {
		return keys[*y] - keys[*x]
	})
	println(b)
	holder := Holder{
		compare: fn [keys] (x &int, y &int) int {
			return keys[*y] - keys[*x]
		}
	}
	a.sort_with_compare(holder.compare)
	println(a)
	sort(mut a, fn [keys] (x &int, y &int) int {
		return keys[*x] - keys[*y]
	})
	println(a)
}

fn converted() {
	n := 7
	add := fn [n] (x int) int {
		return x + n
	}
	println(take(add))
	p := voidptr(add)
	back := unsafe { Transform(p) }
	println(back(4))
	println(p == voidptr(add))
	holder := Holder{
		data: voidptr(add)
	}
	println(unsafe { Transform(holder.data) }(5))
	none_ := unsafe { Transform(nil) }
	println(voidptr(none_) == unsafe { nil })
}

fn many() {
	mut sum := 0
	for i in 0 .. 3000 {
		mut a := [0, 1, 2]
		keys := [i % 3, (i + 1) % 3, (i + 2) % 3]
		C.qsort(a.data, uint(3), uint(8), voidptr(fn [keys] (x &int, y &int) int {
			return keys[*x] - keys[*y]
		}))
		sum = sum * 3 % 10007 + a[0] + a[1] * 2
	}
	println(sum)
}

fn main() {
	sorting()
	converted()
	many()
	n := 3
	os.signal_opt(.usr1, fn [n] (s os.Signal) {
		println('${n} ${names[1]}')
	})!
	C.raise(30)
	mut count := &Count{
		n: 1
	}
	mut worker := uint(0)
	C.pthread_create(voidptr(&worker), unsafe { nil }, voidptr(work), voidptr(count))
	C.pthread_join(voidptr(worker), unsafe { nil })
	println(count.n)
	at_exit(fn [n] () {
		println('bye ${n} ${names[0]}')
	})!
}
