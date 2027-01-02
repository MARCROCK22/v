struct G {
mut:
	m &map[string]bool = unsafe { nil }
}

fn size(m &map[string]bool) int { return m.len }

fn main() {
	mut g := G{}
	_ = g.m
	{
		m := map[string]int{
			'a': 1
			'b': 2
		}
		println(m)
	}
	{
		m := map[string]int{
			'a': 1
			'b': 2
		}
		println(m['b'])
	}
	{
		u := &map[string]bool{
			'a': true
			'b': false
		}
		g.m = u
		println(g.m.len)
	}
	{
		g.m = &map[string]bool{
			'a': true
		}
		println(g.m.len)
	}
	{
		g.m = &map[string]bool{}
		println(g.m.len)
	}
	{
		println(size(&map[string]bool{
			'a': true
		}))
	}
	{
		h := G{
			m: &map[string]bool{
				'a': true
			}
		}
		println(h.m.len)
	}
	{
		u := &map[string]bool{
			'a': true
		}
		println(unsafe { u['a'] })
	}
	{
		u := &map[string]bool{
			'a': true
		}
		println(*u)
	}
	{
		m := map[string][]int{
			'a': [1]
			'b': []
		}
		println(m)
	}
	{
		m := map[int]map[string]int{
			1: {
				'a': 1
			}
		}
		println(m)
	}
	{
		println(map[string]int{
			'a': 1
			'b': 5
		}['b'])
	}
	{
		println(map[string]int{
			'a': 1
			'b': 5
		}.len)
	}
	{
		for k, v in map[string]int{
			'a': 1
			'b': 5
		} {
			println('${k}${v}')
		}
	}
	{
		u := &{
			'a': true
		}
		println(u.len)
	}
}
