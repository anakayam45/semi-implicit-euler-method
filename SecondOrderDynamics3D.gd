extends RefCounted
class_name SecondOrderDynamics3D

var xp: Vector3 # posisi sebelumnya
var y: Vector3 # posisi saat ini
var yd: Vector3 # Kecepatan saat ini

var k1: float
var k2: float
var k3: float

func _init(f: float, z: float, r: float, x0: Vector3):
	k1 = z / (3.14159 * f)
	k2 = 1.0 / ((2.0 * 3.14159 * f) * (2.0 * 3.14159 * f))
	k3 = r * z / (2.0 * 3.14159 * f)
	
	xp = x0
	y = x0
	yd = Vector3.ZERO

func update(T: float, x: Vector3) -> Vector3:
	var xd = (x - xp) / T
	xp = x
	
	var k2_stable = max(k2, 1.1 * (T * T / 4.0 + T * k1 / 2.0))
	
	y = y + T * yd
	yd = yd + T * (x + k3 * xd - y - k1 * yd) / k2_stable
	
	return y

### Set up
#var dynamics: SecondOrderDynamics3D
#@export_group("Visual Dynamics")
#@export var f: float = 2.5   # Frekuensi (Kecepatan respon)
#@export var z: float = 0.5   # Damping (0.5 = membal, 1.0 = tidak membal)
#@export var r: float = -1  # Respon (< 0 = antisipasi/miring ke belakang saat lari)
#
#func _ready():
	#dynamics = SecondOrderDynamics3D.new(f, z, r, global_position)
