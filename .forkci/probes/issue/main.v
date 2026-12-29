import builtin.closure

fn main() {
	for i in 0 .. 200 {
		mut dirty := []voidptr{}
		for _ in 0 .. 50 {
			p := unsafe { malloc(48 + (i % 12) * 16) }
			unsafe { C.memset(p, 0x5a, 48 + (i % 12) * 16) }
			dirty << p
		}
		for p in dirty {
			unsafe { free(p) }
		}
		mut lifetime := closure.new_lifetime()
		lifetime.dispose()!
	}
	println('ok')
}
