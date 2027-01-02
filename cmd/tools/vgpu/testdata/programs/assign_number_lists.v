type Id = int

struct Numbers {
mut:
	a []i64
	b []u8 = [1, 2]
	c [][]i16
	d map[string][]f32
	e ?[]u32
	f []Id
}

struct Outer {
	n Numbers
}

fn sum(list []i64, scale int) i64 {
	mut all := i64(0)
	for x in list {
		all += x
	}
	return all * scale
}

fn lists(all ...[]u16) int {
	mut n := 0
	for list in all {
		n += int(list[0])
	}
	return n
}

fn range(n int) []i32 {
	return [1, n, 3]
}

fn maybe(n int) ?[]u64 {
	if n > 5 {
		return [1, n]
	}
	return none
}

fn several(n int) ([]f64, int) {
	return [n, 2.5], n
}

fn arms(n int) []i8 {
	return if n > 5 { [1, n] } else { [2] }
}

fn matches(n int) []rune {
	return match n {
		1 { [97, n + 97] }
		else { [98] }
	}
}

fn main() {
	n := 300
	wide := i64(40_000_000_007)
	mut x := Numbers{}
	x.a = [1, n, wide]
	x.b = [n, -1, 255, wide, `a`]
	x.c = [[1, wide], [n]]
	x.d['k'] = [1, n, 1.5, wide]
	x.e = [n, -1]
	x.f = [n, 2]
	println(x)
	println(Outer{
		n: Numbers{
			a: [n]
			b: [u8(200), n]
		}
	})
	println(sum([1, n], 2))
	println(lists([1, 2], [n]))
	println(range(n))
	println(maybe(7) or { [] })
	println(maybe(2) or { [3, n] })
	f, _ := several(n)
	println(f)
	println(arms(n))
	println(matches(1))
	mut list := [u8(1), n, -1]
	list = [n + 1, n * 2, -n]
	println(list)
	println(list == [45, 88, 212])
	mut wides := [][]i64{len: 2}
	wides[1] = [1, n]
	wides << [[1, 2], [n]]
	println(wides)
	wides = unsafe { [[n], ([1, 2])] }
	println(wides)
	more := [...x.a, 5, n]
	println(more)
	ids := [Id(3), n]
	println(ids)
	x.f << [1, 2]
	x.f.prepend([n])
	println(x.f)
	floats := [f32(1), n, 2.5]
	println(floats)
	mut shorts := [i16(1), 2, 3]
	copy(mut shorts, [i16(7), 8])
	println(shorts)
}
