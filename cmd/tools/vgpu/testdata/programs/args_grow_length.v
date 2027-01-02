struct C {
mut:
	a []int
	b []bool
}

struct T {
mut:
	tc &C
}

fn (mut t T) set(idx int, v int) {
	if t.tc.a.len <= idx {
		start := t.tc.a.len
		amount := idx + 1 - start
		unsafe {
			t.tc.a.grow_len(amount)
			t.tc.b.grow_len(amount)
			vmemset(&t.tc.a[start], 0, int(amount) * int(sizeof(int)))
			vmemset(&t.tc.b[start], 0, int(amount))
		}
	}
	t.tc.a[idx] = v
	t.tc.b[idx] = true
}

fn main() {
	mut t := T{
		tc: &C{}
	}
	mut caps := 0
	mut last := unsafe { nil }
	for i in 0 .. 1000 {
		t.set(i, i)
		if t.tc.a.data != last {
			last = t.tc.a.data
			caps++
		}
	}
	println(caps)
	println(t.tc.a.cap)
}
