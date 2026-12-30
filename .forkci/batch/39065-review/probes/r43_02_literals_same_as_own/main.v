import config

struct Holder {
mut:
	l &config.Limits
}

struct Wrap {
mut:
	h Holder
}

fn read(l &config.Limits) int {
	return l.size
}

fn f1() {
	mut h := Holder{
		l: &config.limits
	}
	h.l.size = 3
}

fn f2() {
	h := Holder{
		l: &config.limits
	}
	println(h.l.size)
}

fn f3() {
	mut h := &Holder{
		l: &config.limits
	}
	h.l.size = 3
}

fn f4() {
	mut hs := [Holder{
		l: &config.limits
	}]
	hs[0].l.size = 3
}

fn f5() {
	mut w := Wrap{
		h: Holder{
			l: &config.limits
		}
	}
	w.h.l.size = 3
}

fn f6() {
	mut h := Holder{
		l: &(config.limits)
	}
	h.l.size = 3
}

fn f7() {
	mut h := Holder{
		l: unsafe { &config.limits }
	}
	h.l.size = 3
}

fn f8() {
	mut h := Holder{
		l: &config.Limits{}
	}
	h.l = &config.limits
	h.l.size = 3
}

fn f9() {
	mut h := Holder{
		l: &config.Limits{}
	}
	h = Holder{
		l: &config.limits
	}
	h.l.size = 3
}

fn f10() {
	mut h := if config.sides.len > 1 {
		Holder{
			l: &config.limits
		}
	} else {
		Holder{
			l: &config.spare
		}
	}
	h.l.size = 3
}

fn main() {
	f1()
	f2()
	f3()
	f4()
	f5()
	f6()
	f7()
	f8()
	f9()
	f10()
}
