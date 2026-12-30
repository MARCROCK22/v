import holders
import labels
import payloads

// `labels` has a generic struct `Payload`, too. `holders` does not import it.
fn test_field_with_the_name_of_a_generic_struct_of_another_module() {
	holder := holders.Holder[int]{
		one: payloads.Payload[int]{
			value: 1
		}
		opt: payloads.Payload[int]{
			value: 2
		}
	}
	assert holder.one.value == 1
	opt := holder.opt or { payloads.Payload[int]{} }
	assert opt.value == 2
	assert labels.Payload[int]{ label: 3 }.label == 3
	assert holders.new_holder(payloads.Payload[string]{ value: 'a' }).one.value == 'a'
}
