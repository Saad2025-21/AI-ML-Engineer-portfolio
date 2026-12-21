class Message:
    msg_counter = 1
    def __init__(self,sender,content):
        self.sender = sender
        self.content = content
        self.id = Message.msg_counter
        Message.msg_counter +=1
        
    def __str__(self):
        return f"{self.id} {self.sender.username}: {self.content}"

class User:
    def __init__(self,username):
        self.username = username
        self.chatroom = None
        
    def joinchatroom(self,chatroom):
        if self.chatroom:
            print(f"{self.username} already in the chatroom")
        else:
            chatroom.addUser(self)
            self.chatroom = chatroom
            print(f"{self.username} entered {chatroom.name}")
        
    def leavechatroom(self,chatroom):
        if not self.chatroom:
            print(f"{self.username} is not in any chatroom")
        else:
            chatroom.removeUser(self)
            self.chatroom = None
            print(f"{self.username} left the {chatroom.name}")
            
    def send_message(self,content):
        if not self.chatroom:
            print(f"{self.username} is not in any chatroom")
        else:
            self.chatroom.broadcast(self,content)
            
class Chatroom():
    def __init__(self,name):
        self.name = name
        self.users = []
        self.messages =[]
        
    def addUser(self,user):
        self.users.append(user)
        
    def removeUser(self,user):
        self.users.remove(user)
    
    def broadcast(self,sender,content):
        message = Message(sender,content)
        self.messages.append(message)
        print(message)
        
    def showhistory(self):
        print("history of the chat")
        for msg in self.messages:
            print(msg)

room = Chatroom("Python Louge")

u1 = User("saad")
u2 = User("Alice")

u1.joinchatroom(room)
u2.joinchatroom(room)

u1.send_message("Hello! ALice")
u2.send_message("Hello! Saad")

room.showhistory()
   
u1.leavechatroom(room)
u2.leavechatroom(room)

