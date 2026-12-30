import holders
import payloads

fn test_field_with_a_selectively_imported_generic_struct() {
	holder := holders.Holder[int]{
		one:    payloads.Payload[int]{
			value: 1
		}
		many:   [payloads.Payload[int]{ value: 2 }]
		opt:    payloads.Payload[int]{
			value: 3
		}
		nested: payloads.Payload[payloads.Payload[int]]{
			value: payloads.Payload[int]{
				value: 4
			}
		}
		pair:   holders.Pair[int, holders.Item]{
			a: 5
			b: holders.Item{
				id: 6
			}
		}
	}
	assert holder.one.value == 1
	assert holder.many[0].value == 2
	opt := holder.opt or { payloads.Payload[int]{} }
	assert opt.value == 3
	assert holder.nested.value.value == 4
	assert holder.pair.a == 5
	assert holder.pair.b.id == 6
}

fn test_parameter_with_a_selectively_imported_generic_struct() {
	holder := holders.new_holder(payloads.Payload[string]{ value: 'a' })
	assert holder.one.value == 'a'
	assert holder.many.len == 1
	assert holders.Holder[int]{}.one.value == 0
}
