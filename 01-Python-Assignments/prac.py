'''
class Person:   
    def __init__(self,name,age=None,add=None):
        self.name = name
        self.age = age
        self.add= add
        print(name,age,add)
p1=Person("rahul",21,"Mumbai")
p1=Person("rahul")
'''
'''
class Player:
    count = 0
    def __init__(self):
        Player.count +=1
        print(Player.count)
    
    
p = Player()
p2 = Player()
'''
'''

class Mom():
    def __init__(self):
        print("this is parent")

class Dad():
    def __init__(self):
        print("this is DAD")
    
class child(Mom,Dad):
    def __init__(self):
        super().__init__()
        Dad.__init__(self)
        print("thsi is child")
    
c = child()
'''

