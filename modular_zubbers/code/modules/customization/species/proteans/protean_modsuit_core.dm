/obj/item/mod/core/standard/protean
	name = "\improper MOD 普罗蒂安核心"
	icon_state = "mod-core-ethereal"
	desc = "如果你看到这段描述，就去冲程序员大喊，告诉他们你是怎么做到的。"

	/// We handle as many interactions as possible through the species datum
	/// The species handles cleanup on this
	var/datum/species/protean/linked_species

/obj/item/mod/core/standard/protean/Destroy()
	linked_species = null
	return ..()
