from django.shortcuts import render
from django.db import connection
from django.http import HttpResponse
from django.shortcuts import HttpResponseRedirect,redirect
from cancerapp.forms import pform
from cancerapp.models import pmodel
from datetime import *
import datetime
today_date=datetime.date.today()
today=today_date.strftime("%Y-%m-%d")
# Create your views here.
def index(request):
 return render(request,'index.html')
def adminhome(request):
 return render(request,'adminhome.html')
def donorhome(request):
  return render(request,'donorhome.html')
def Registrationform(request):
 return render(request,'Registrationform.html')
def login(request):
  return render(request,'login.html')
def request(request):
  return render(request,'viewuser.html')
def userhome(request):
  return render(request,'userhome.html')
def apprpatients(request):
  cur=connection.cursor()
  s="select * from medicine,register where medicine.uid=register.uid"
  cur.execute(s)
  result=cur.fetchall()
  cr=[]
  for row in result:
    w={'rqid':row[0],'rtype':row[1],'dlts':row[2],'status':row[3],'name':row[6],'address':row[7],'phoneno':row[8],'dob':row[12]}
    cr.append(w)
  return render(request,'apprpatients.html',{'cr':cr})
def patientrequest(request):
  cur=connection.cursor()
  s="select * from medicine,register where medicine.uid=register.uid"
  cur.execute(s)
  result=cur.fetchall()
  cr=[]
  for row in result:
    w={'rqid':row[0],'rtype':row[1],'dlts':row[2],'status':row[3],'name':row[6]}
    cr.append(w)
  return render(request,'patientrequest.html',{'cr':cr})
def deletecategory(request):
  cursor=connection.cursor()
  id=request.GET['cid']
  s="delete from category where cid='%s'"%(id)
  cursor.execute(s)
  msg="<script>alert('sucessfully deleted');window.location='/category/';</script>"
  return HttpResponse(msg)
def updatehospital(request):
  cursor=connection.cursor()
  oid=request.GET['id']
  s="select * from hospital where hosid='%s'"%(oid)
  cursor.execute(s)
  rs=cursor.fetchall()
  ou=[]
  for row in rs:
    w={'hosid':row[0],'hosname':row[1],'hosadd':row[2],'hosdi':row[3],'hosemail':row[4],'hosph':row[5],'weblink':row[6]}
    ou.append(w)
  return render(request,'updatehospital.html',{'ou':ou})
def updatehospitalaction(request):
  cursor=connection.cursor()
  a=request.GET['name']
  b=request.GET['address']
  c=request.GET['district']
  d=request.GET['email']
  e=request.GET['phn']
  f=request.GET['weblink']
  oi=request.GET['id']
  s="update hospital set hosname='%s',hosadd='%s',hosdi='%s',hosemail='%s',hosph='%s',weblink='%s' where hosid='%s'"%(a,b,c,d,e,f,oi)
  cursor.execute(s)
  msg="<script>alert('sucessfully updated');window.location='/hospital/';</script>"
  return HttpResponse(msg)
def cataction(request):
  cursor=connection.cursor()
  category=request.GET['category']
  sql="insert into category(category)values('%s')"%(category)
  cursor.execute(sql)
  msg="<script>alert('added');window.location='/category/';</script>"
  return HttpResponse(msg)
def regaction(request):
    cursor=connection.cursor()
    na=request.GET['Name']
    ad=request.GET['Address']
    ph=request.GET['Phoneno']
    st=request.GET['Street']
    ct=request.GET['City']
    pn=request.GET['Pincode']
    dob=request.GET['DOB']
    em=request.GET['Email']
    gn=request.GET['t4']
    pas=request.GET['Pass']
    sql="insert into register(name,address,phoneno,street,city,pincode,dob,email,gender)values('%s','%s','%s','%s','%s','%s','%s','%s','%s')"%(na,ad,ph,st,ct,pn,dob,em,gn)
    cursor.execute(sql)
    sql1="select max(uid) as uid from register"
    cursor.execute(sql1)
    rs=cursor.fetchall()
    for row in rs:
      sql3="insert into login(uid,username,password,utype)values('%s','%s','%s','user')"%(row[0],em,pas)
      cursor.execute(sql3)
    msg="<script>alert('sucessfully inserted');window.location='/Registrationform/';</script>"
    return HttpResponse(msg)
def login(request):
  return render(request,'login.html')
def loginaction(request):
  cursor=connection.cursor()
  un=request.GET['uname']
  up=request.GET['upass']
  s="select * from login where username='%s' and password='%s'"%(un,up)
  cursor.execute(s)
  if(cursor.rowcount)>0:
    rs=cursor.fetchall()
    for row in rs:
      request.session['uid']=row[0]
      request.session['utype']=row[1]
      request.session['status']=row[5]
    if(request.session['utype']=="admin"):
      return render (request,'adminhome.html')
    elif(request.session['utype']=="user"):
      return render(request,'userhome.html')
    elif(request.session['utype']=="donor" and request.session['status']== 'approved'):
      return render(request,'donorhome.html')
    elif(request.session['utype']=='doctor'):
      return render(request,'doctorhome.html')
  else:
    msg="<script>alert('login failed');window.location='/login/';</script>"
  return HttpResponse(msg)
def Doctor(request):
  return render(request,'Doctor.html')
def docaction(request):
  cur=connection.cursor()
  nam=request.GET['Name']
  add=request.GET['Address']
  hn=request.GET['HosName']
  li=request.GET['lino']
  ema=request.GET['Email']
  phno=request.GET['Phno']
  qua=request.GET['Qualification']
  exe=request.GET['Experience']
  pas=request.GET['pass']
  sql="insert into doctor(docname,docadd,dochos,lino,docemail,docph,docqu,docex)values('%s','%s','%s','%s','%s','%s','%s','%s')"%(nam,add,hn,li,ema,phno,qua,exe)
  cur.execute(sql)
  sql1="select max(docid) as docid from doctor"
  cur.execute(sql1)
  rs=cur.fetchall()
  for row in rs:
    sql3="insert into login(uid,username,password,utype,status)values('%s','%s','%s','doctor','pending')"%(row[0],ema,pas)
  cur.execute(sql3)
  msg="<script>alert('Sucessfully Registered');window.location='/Doctor/';</script>"
  return HttpResponse(msg)
def doctorhome(request):
  return render(request,'doctorhome.html')
def donor(request):
  return render(request,'donor.html')
def donaction(request):
  cur=connection.cursor()
  dn=request.GET['Name']
  dd=request.GET['Address']
  oc=request.GET['Occupation']
  de=request.GET['Email']
  dp=request.GET['Phoneno']
  ui=request.GET['Uidno']
  pas=request.GET['Pass']
  sql="insert into donor(donname,donadd,donoc,donemail,donph,uidno,status)values('%s','%s','%s','%s','%s','%s','%s')"%(dn,dd,oc,de,dp,ui,'pending')
  cur.execute(sql)
  sql1="select max(donid) as donid from donor"
  cur.execute(sql1)
  rs=cur.fetchall()
  for row in rs:
    sql3="insert into login(uid,username,password,utype,status)values('%s','%s','%s','donor','pending')"%(row[0],de,pas)
  cur.execute(sql3)
  msg="<script>alert('Sucessfully registered');window.location='/donor/';</script>"
  return HttpResponse(msg)
def hospital(request):
  cur=connection.cursor()
  s="select * from hospital"
  cur.execute(s)
  result=cur.fetchall()
  cr=[]
  for row in result:
    w={'hosid':row[0],'hosname':row[1],'hosadd':row[2],'hosdi':row[3],'hosemail':row[4],'hosph':row[5],'weblink':row[6]}
    cr.append(w)
  return render(request,'hospital.html',{'cr':cr})
 
def hosaction(request):
  cur=connection.cursor()
  hn=request.GET['name']
  hd=request.GET['address']
  hdi=request.GET['district']
  he=request.GET['email']
  hp=request.GET['phn']
  wl=request.GET['weblink']
  sql="insert into hospital(hosname,hosadd,hosdi,hosemail,hosph,weblink)values('%s','%s','%s','%s','%s','%s')"%(hn,hd,hdi,he,hp,wl)
  cur.execute(sql)
  msg="<script>alert('Sucessfully Registered');window.location='/hospital/';</script>"
  return HttpResponse(msg)
def Medicine(request):
  cur=connection.cursor()
  id=request.session['uid']
  s="select * from medicine where uid=%s"%(id)
  cur.execute(s)
  result=cur.fetchall()
  cr=[]
  for row in result:
    w={'rqid':row[0],'rtype':row[1],'dlts':row[2]}
    cr.append(w)
  return render(request,'Medicine.html',{'cr':cr})
def medaction(request):
  cur=connection.cursor()
  uid=request.session['uid']
  mn=request.GET['type']
  me=request.GET['dlt']
  sql="insert into medicine(uid,rtype,dlts,status)values('%s','%s','%s','pending')"%(uid,mn,me)
  cur.execute(sql)
  msg="<script>alert('inserted');window.location='/Medicine/';</script>"
  return HttpResponse(msg)

def donationdone(request):
  cur=connection.cursor()
  rqid=request.GET['id']
  s="select * from donations where rqid=%s"%(rqid)
  cur.execute(s)
  result=cur.fetchall()
  cr=[]
  for row in result:
    w={'doid':row[0],'ddate':row[1],'don':row[2],'type':row[3],'status':row[4],'rqid':row[5],'uid':row[6]}
    cr.append(w)
  return render(request,'donationdone.html',{'cr':cr})

def Stock(request):
 return render(request,'Stock.html')
def Stockaction(request):
  cur=connection.cursor()
  mnm=request.GET['MedicineName']
  mco=request.GET['Count']
  sql="insert into stock(mediname,medicount)values('%s','%s')"%(mnm,mco)
  cur.execute(sql)
  msg="<script>alert('updated');window.location='/Stock/';</script>"
  return HttpResponse(msg)

def donationhis(request):
  cur=connection.cursor()
  s="select * from donations where uid=%s"%(request.session['uid'])
  cur.execute(s)
  result=cur.fetchall()
  cr=[]
  for row in result:
    w={'doid':row[0],'ddate':row[1],'don':row[2],'type':row[3],'status':row[4],'rqid':row[5],'uid':row[6]}
    cr.append(w)
  return render(request,'donationhis.html',{'cr':cr})

def donations(request):
  return render(request,'donations.html')
def doaction(request):
  cur=connection.cursor()
  dda=request.GET['Ddate']
  amt=request.GET['Amt']
  ty=request.GET['Type']
  sql="insert into donations(ddate,amt,type)values('%s','%s','%s')"%(dda,amt,ty)
  cur.execute(sql)
  msg="<script>alert('sucessfull');window.location='/donations/';</script>"
  return HttpResponse(msg)
def documents(request):
  rqid=request.GET['id']
  return render(request,'documents.html',{'id':rqid})
def mdonate(request):
  rqid=request.GET['id']
  return render(request,'mdonate.html',{'rqid':rqid})
def fdonate(request):
  rqid=request.GET['id']
  return render(request,'fdonate.html',{'rqid':rqid})
def fdaction(request):
  cur=connection.cursor()
  rqid=request.GET['rqid']
  uid=request.session['uid']
  mn=request.GET['amt']
  od=today
  sql="insert into donations(ddate,don,type,status,rqid,uid)values('%s','%s','Financial support','pending','%s','%s')"%(today,mn,rqid,uid)
  cur.execute(sql)
  msg="<script>alert('inserted');window.location='/apprpatients/';</script>"
  return HttpResponse(msg)

def medsaction(request):
  cur=connection.cursor()
  rqid=request.GET['rqid']
  uid=request.session['uid']
  mn=request.GET['details']
  sql="insert into donations(ddate,don,type,status,rqid,uid)values('%s','%s','Medicine support','pending','%s','%s')"%(today,mn,rqid,uid)
  cur.execute(sql)
  msg="<script>alert('Send');window.location='/apprpatients/';</script>"
  return HttpResponse(msg)
def docuaction(request):
  if request.method == "POST":
    MyProfileForm = pform(request.POST, request.FILES)
    if MyProfileForm.is_valid():
      profile =pmodel()
      profile.img = MyProfileForm.cleaned_data["img"]
      profile.type =request.POST["type"]
      profile.rqid =request.POST["rqid"]
      profile.save()
      html = "<script>alert('successfully added!');window.location='/Medicine/';</script>"
      saved = True
    else:
      MyProfileForm = pform()
      html = "<script>alert('failed! ');window.location='/Medicine/';</script>"
  return HttpResponse(html)
def viewuser(request):
  cur=connection.cursor()
  s="select * from register"
  cur.execute(s)
  result=cur.fetchall()
  cr=[]
  for row in result:
    w={'userid':row[0],'name':row[1],'address':row[2],'phoneno':row[3],'street':row[4],'city':row[5],'pincode':row[6],'dob':row[7],'email':row[8]}
    cr.append(w)
  return render(request,'viewuser.html',{'cr':cr})
def doreceived(request):
  cur=connection.cursor()
  s="select * from donations"
  cur.execute(s)
  result=cur.fetchall()
  cr=[]
  for row in result:
    w={'ddate':row[1],'don':row[2],'type':row[3]}
    cr.append(w)
  return render(request,'doreceived.html',{'cr':cr})
def viewdonor(request):
  cur=connection.cursor()
  s="select * from donor"
  cur.execute(s)
  result=cur.fetchall()
  cr=[]
  for row in result:
    w={'donid':row[0],'donname':row[1],'donadd':row[2],'donoc':row[3],'donemail':row[4],'donph':row[5],'uidno':row[6] ,'status':row[7]}
    cr.append(w)
  return render(request,'viewdonor.html',{'cr':cr})
def viewhospital(request):
  cur=connection.cursor()
  s="select * from hospital"
  cur.execute(s)
  result=cur.fetchall()
  cr=[]
  for row in result:
    w={'hosid':row[0],'hosname':row[1],'hosadd':row[2],'hosdi':row[3],'hosemail':row[4],'hosph':row[5],'weblink':row[6]}
    cr.append(w)
  return render(request,'viewhospital.html',{'cr':cr})
def viewdoctor(request):
  cur=connection.cursor()
  s="select * from doctor inner join login on doctor.docid=login.uid where login.utype='doctor'"
  cur.execute(s)
  result=cur.fetchall()
  cr=[]
  for row in result:
    w={'docid':row[0],'docname':row[1],'docadd':row[2],'dochos':row[3],'lino':row[4],'docemail':row[5],'docph':row[6],'docqu':row[7],'docex':row[8],'status':row[14]}
    cr.append(w)
  return render(request,'viewdoctor.html',{'cr':cr})
def viewdocuments(request):
  cur=connection.cursor()
  s="select * from docs"
  cur.execute(s)
  result=cur.fetchall()
  cr=[]
  for row in result:
    w={'files':row[0],'type':row[1]}
    cr.append(w)
  return render(request,'viewdocuments.html',{'cr':cr})
def viewmedicine(request):
  cur=connection.cursor()
  s="select * from medicine"
  cur.execute(s)
  result=cur.fetchall()
  cr=[]
  for row in result:
    w={'medid':row[0],'medname':row[1],'medexp':row[2],'medcount':row[3]}
    cr.append(w)
  return render(request,'viewmedicine.html',{'cr':cr})
def deleteuser(request):
  cursor=connection.cursor()
  uid=request.GET['id']
  s="delete from register where userid='%s'"%(uid)
  cursor.execute(s)
  msg="<script>alert('sucessfully deleted');window.location='/viewuser/';</script>"
  return HttpResponse(msg)
def deletemedicine(request):
  cursor=connection.cursor()
  medid=request.GET['id']
  s="delete from medicine where medid='%s'"%(medid)
  cursor.execute(s)
  msg="<script>alert('sucessfully deleted');window.location='/viewmedicine/';</script>"
  return HttpResponse(msg)
def dhospital(request):
  cursor=connection.cursor()
  id=request.GET['sid']
  s1="delete from hospital where hosid='%s'"%(id)
  cursor.execute(s1)
  msg="<script>alert('sucessfully deleted');window.location='/hospital/';</script>"
  return HttpResponse(msg)
def approve(request):
  cursor=connection.cursor()
  id=request.GET['sid']
  sql="update donor set status='approved' where donid='%s'"%(id)
  cursor.execute(sql)
  sql1="update login set status='approved' where uid='%s'"%(id)
  cursor.execute(sql1)
  msg="<script>alert('updated');window.location='/viewdonor/';</script>"
  return HttpResponse(msg)
def donated(request):
  cursor=connection.cursor()
  id=request.GET['id']
  sql="update donations set status='donated' where doid='%s'"%(id)
  cursor.execute(sql)
  msg="<script>alert('updated');window.location='/patientrequest/';</script>"
  return HttpResponse(msg)

def reject(request):
  cursor=connection.cursor()
  id=request.GET['sid']
  sql="update donor set status='rejected' where donid='%s'"%(id)
  cursor.execute(sql)
  sql1="update login set status='rejected' where uid='%s'"%(id)
  cursor.execute(sql1)
  msg="<script>alert('updated');window.location='/viewdonor/';</script>"
  return HttpResponse(msg)
def accept(request):
  cursor=connection.cursor()
  id=request.GET['sid']
  sql="update login set status='approved' where uid='%s'"%(id)
  cursor.execute(sql)
  msg="<script>alert('updated');window.location='/viewdoctor/';</script>"
  return HttpResponse(msg)
def rej(request):
  cursor=connection.cursor()
  id=request.GET['mid']
  sql="update login set status='rejected' where uid='%s'"%(id)
  cursor.execute(sql)
  msg="<script>alert('updated');window.location='/viewdoctor/';</script>"
  return HttpResponse(msg)
def approve1(request):
  cursor=connection.cursor()
  id=request.GET['id']
  sql="update medicine set status='approved' where rqid='%s'"%(id)
  cursor.execute(sql)
  msg="<script>alert('updated');window.location='/patientrequest/';</script>"
  return HttpResponse(msg)
def reject1(request):
  cursor=connection.cursor()
  id=request.GET['id']
  sql="update medicine set status='rejected' where rqid='%s'"%(id)
  cursor.execute(sql)
  msg="<script>alert('updated');window.location='/patientrequest/';</script>"
  return HttpResponse(msg)
def logout(request):
	try:
		del request.session['uid']
		del request.session['utype']
	except:
		pass
	return HttpResponse("<script>alert('Logged out');window.location='/index/';</script>")  

#chat section

def chat(request):
  cursor=connection.cursor()
  sql1="select *from register where uid in (select uid from chatm where did=%s)"%(request.session['uid'])
  cursor.execute(sql1)
  rs=cursor.fetchall()
  clist1=[]
  for row in rs:
  	y={'uid':row[0],'Fname':row[1]}
  	clist1.append(y)
  return render(request,'chat.html',{'cat':clist1})

def chats(request):
  cursor=connection.cursor()
  sql1="select * from doctor"
  cursor.execute(sql1)
  rs=cursor.fetchall()
  clist1=[]
  for row in rs:
  	y={'docid':row[0],'dname':row[1]}
  	clist1.append(y)
  return render(request,'chats.html',{'cat':clist1})

def dconsult1(request):
	cursor=connection.cursor()
	uid=request.GET['id']
	s="select * from chatm inner join chats on chats.chat_id=chatm.chat_id where did=%s and uid=%s order by chat_date asc "%(request.session['uid'],request.GET['id'])
	#print s
	cursor.execute(s)
	rs=cursor.fetchall()
	clist1=[]
	for row in rs:
		w={'chatid':row[0],'uid':row[1],'cdate':row[3],'msg':row[5],'typ':row[6]}
		clist1.append(w)
		""" s1="select * from chats where chat_id=%s"%(row[0])
		cursor.execute(s1)
		rs1=cursor.fetchall()
		slist1=[]
		for row1 in rs1:
			w1={'msg':row1[1],'typ':row1[2]}
			slist1.append(w1) """

	return render(request,'dconsult1.html',{'clist':clist1,'uid':uid})

def dconsultact(request):
	cursor=connection.cursor()
	did=request.session['uid']
	uid=request.GET['uid']
	msg=request.GET['msg']
	cd=datetime.datetime.today()
	s="select * from chatm where uid=%s and did=%s and chat_date='%s'"%(uid,did,cd)
	cursor.execute(s)
	if(cursor.rowcount>0):
		ss="select max(chat_id) as chatid from chatm"
		cursor.execute(ss)
		rss=cursor.fetchall()
		for row in rss:
			chid=row[0]
			sql="insert into chats (chat_id,msg,typ) values ('%s','%s','D')"%(chid,msg)
			cursor.execute(sql)
	else:
		sql="insert into chatm (did,chat_date,uid) values ('%s','%s','%s')"%(did,cd,uid)
		cursor.execute(sql)
		ss="select max(chat_id) as chatid from chatm"
		cursor.execute(ss)
		rss=cursor.fetchall()
		for row in rss:
			chid=row[0]
			sql="insert into chats (chat_id,msg,typ) values ('%s','%s','D')"%(chid,msg)
			cursor.execute(sql)
	msg="<script>alert('sucess');window.location='/chat/';</script>"
	return HttpResponse(msg)


def consult(request):
	cursor=connection.cursor()
	uid=request.GET['id']
	s="select * from chatm inner join chats on chats.chat_id=chatm.chat_id where did=%s and uid=%s order by chat_date asc "%(request.GET['id'],request.session['uid'])
	#print s
	cursor.execute(s)
	rs=cursor.fetchall()
	clist1=[]
	for row in rs:
		w={'chatid':row[0],'uid':row[1],'cdate':row[3],'msg':row[5],'typ':row[6]}
		clist1.append(w)
		""" s1="select * from chats where chat_id=%s"%(row[0])
		cursor.execute(s1)
		rs1=cursor.fetchall()
		slist1=[]
		for row1 in rs1:
			w1={'msg':row1[1],'typ':row1[2]}
			slist1.append(w1) """


	return render(request,'consult.html',{'clist':clist1,'uid':uid})

def consultact(request):
	cursor=connection.cursor()
	uid=request.session['uid']
	did=request.GET['did']
	msg=request.GET['msg']
	cd=datetime.datetime.today()
	s="select * from chatm where uid=%s and did=%s and chat_date='%s'"%(uid,did,cd)
	cursor.execute(s)
	if(cursor.rowcount>0):
		ss="select max(chat_id) as chatid from chatm"
		cursor.execute(ss)
		rss=cursor.fetchall()
		for row in rss:
			chid=row[0]
			sql="insert into chats (chat_id,msg,typ) values ('%s','%s','U')"%(chid,msg)
			cursor.execute(sql)
	else:
		sql="insert into chatm (did,chat_date,uid) values ('%s','%s','%s')"%(did,cd,uid)
		cursor.execute(sql)
		ss="select max(chat_id) as chatid from chatm"
		cursor.execute(ss)
		rss=cursor.fetchall()
		for row in rss:
			chid=row[0]
			sql="insert into chats (chat_id,msg,typ) values ('%s','%s','U')"%(chid,msg)
			cursor.execute(sql)
	

	msg="<script>window.location='/chats/';</script>"
	return HttpResponse(msg)


  



  