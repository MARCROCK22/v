struct Pack {
	name string
	list []string
}

fn main() {
	for i in 0 .. 2 {
		packs := [Pack{
			name: 'p'.repeat(3)
			list: ['q'.repeat(2)]
		}]
		pack := packs[i] or {
			Pack{
				name: 'other'.repeat(1)
			}
		}
		println('${pack.name} ${pack.list}')
	}
}
