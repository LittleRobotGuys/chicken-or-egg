class_name ChxData
extends Resource

enum Stage{EGG,CHICK,ADULT}
enum Sex{HEN,ROOSTER}

@export var id: StringName
@export var display_name: String = ""
@export var sex: Sex = Sex.HEN
@export var stage: Stage = Stage.ADULT
@export var age_days: float = 0.0

# Inheritable attributes
@export_range(0,24) var color: int = 0
@export_range(0.0, 1.0) var hunger: float = 0.0
@export_range(0.0, 1.0) var aggression: float = 0.0
@export_range(0.0, 1.0) var incubation: float = 0.0
@export_range(0.0, 1.0) var speed: float = 0.0
@export_range(0.0, 1.0) var size: float = 0.0
@export_range(0.0, 1.0) var breeding: float = 0.0
@export_range(0.0, 1.0) var community: float = 0.0
@export_range(0.0, 1.0) var longevity: float = 0.0

# Spatial attributes
@export var position: Vector2 = Vector2.ZERO

func to_dict() -> Dictionary:
	return {
		"id":id, "name": display_name, "color":color, "sex":sex,
		"age_days":age_days, "hunger":hunger, "pos":[position.x, position.y],
		"aggression":aggression, "incubation":incubation, "speed":speed,
		"size":size, "breeding":breeding, "community":community, "longevity":longevity,
	}
	
static func from_dict(d:Dictionary) -> ChxData:
	var c:=ChxData.new()
	c.id = d.get("id", &"")
	c.display_name = d.get("name", "")
	c.color = d.get("color", "")
	c.sex = d.get("sex", "")
	c.age_days = d.get("age_days", "")
	c.hunger = d.get("hunger", "")
	var p:Array = d.get("pos", [0.0,0.0])
	c.position = Vector2(p[0],p[1])
	c.aggression = d.get("aggression", "")
	c.incubation = d.get("incubation", "")
	c.speed = d.get("speed", "")
	c.size = d.get("size", "")
	c.breeding = d.get("breeding", "")
	c.community = d.get("community", "")
	c.longevity = d.get("longevity", "")
	return c
