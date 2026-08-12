extends Resource
class_name GOAP

@export var promena: int
var owner: Node
var player_visible: bool = false

var shoot = {}
var find = {}
var flee = {}
var reload = {}
var actions: Array = []
var ultimate_goal = "player_dead"
var plans: Array = []
var I: int  = 0

func make_a_plan():
	shoot = {"Precond" : ["player_visible", "gun_reloaded"],
			"If" : [owner.player_visible, owner.weapon.ammo > 0],
			"Effect" : "player_dead",
			"Func" : Callable(owner, "shoot"),
			"Cost" : 1}
			
	find = {"Precond" : [""],
			"Effect" : "player_visible",
			"If" : [true],
			"Func" : Callable(owner, "find"),
			"Cost" : 1}
			
	flee = {"Precond" : [""],
			"Effect" : "safe",
			"If" : [true],
			"Func" : Callable(owner, "flee"),
			"Cost" : 1}
	
	reload = {"Precond" : ["no_ammo"],
			"Effect" : "gun_reloaded",
			"If" : [owner.weapon.ammo == 0],
			"Func" : Callable(owner, "reload"),
			"Cost" : 1}
			
	actions = []
	
	actions.clear()
	actions.append(shoot)
	actions.append(find)
	actions.append(flee)
	actions.append(reload)
	
	plans.clear()
	#player_visible = owner.player_visible
	
	if owner.hp < 10:
		ultimate_goal = "safe"
	else:
		ultimate_goal = "player_dead"
	
	I = 0
	#_search(ultimate_goal, I)
	search_v3(ultimate_goal, I)
	#print("-------")
	#print(plans)
	##print("----")
	##print(I)
	#print("-------")
	for plan in plans:
		var j = 0
		plan.append(0)
		for i in plan:
			j += 1
			if j < plan.size():
				plan[plan.size() - 1] += i["Cost"] # TOHLE JE NEJSPÍŠ ŠPATNĚ // 16.12. MYSLÍM, ŽE NENÍ
		
	var min_cost = 99
	for plan in plans:
		if plan[plan.size() - 1] < min_cost:
			min_cost = plan[plan.size() - 1]
			
	for plan in plans:
		if plan[plan.size() - 1] == min_cost:
			plan[plan.size() - 2]["Func"].call()
			
		# 10.3. MYŠLÍM, ŽE JSEM UDĚLAL POKROK. PADÁ MI TO, KDYŽ CHCOU ZAČÍT PŘEBÍJET
		
		# 10.12. SKONŠIL JSEM TADY. ZKONTROLOVAT CHYBY. DODĚLAT.
		
	#for i in actions:
		#if i["Effect"] == ultimate_goal:
			#if i["Precond"] == "player_visible" && owner.player_visible:
				#owner.shoot()
			#else:
				#search(i["Precond"])
			
	#1.12. TU JSEM SKONČIL - docela úspěch, zkusit přidat další akce + vymyslet více větví a vybrání větve
	
	
	
func search(precond: String):
	for action in actions:
		if action["If"] == true && action["Effect"] == precond:
			action["Func"].call()
		elif action["Effect"] == precond:
			search(action["Precond"])
			
func _search(precond: String, i: int):
	for action in actions:
		if action["If"].all(func(v): return v) && action["Effect"] == precond:
			plans.append([])         
			plans[I].append(action)
		elif action["Effect"] == precond:
			for j in action["Precond"]:
				if plans.size() < I + 1:
					plans.append([])
				plans[I].append(action)
				#print(j)
				_search(j, I)
				I += 1
	# 16.12. Potřebuji smazat část .all(func(v): return v) - prostě píčovina; musím "řešit" jenom akce, které nemůžu hned splnit, protože ve finále všechno, co ten plán dělá je jen to, že vybere, jaká akce se má zavolat, takže nedává smysl volat akci B, která má "If" = true, když akce C nemá splněné "If" (JE TO PLÁN KURVA, MUSÍ TO K NĚČEMU VÉST)
	
		#if action["Precond"] == "":
			#owner.find()
		#if action["Effect"] == precond:
			#search(action["Precond"])
func search_v3(precond: String, i: int):
	for action in actions:
		if action["If"].all(func(v): return v) && action["Effect"] == precond:
			if plans.size() < I + 1:
				plans.append([])         
			plans[I].append(action)
		elif action["Effect"] == precond:
			var k = 0
			for j in action["Precond"]:
				if action["If"][k] == false:
					if plans.size() < I + 1:
						plans.append([])
					plans[I].append(action)
					search_v3(j, I)
					I += 1
				k += 1
