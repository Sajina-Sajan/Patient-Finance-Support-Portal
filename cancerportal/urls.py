"""cancerportal URL Configuration

The `urlpatterns` list routes URLs to views. For more information please see:
    https://docs.djangoproject.com/en/4.0/topics/http/urls/
Examples:
Function views
    1. Add an import:  from my_app import views
    2. Add a URL to urlpatterns:  path('', views.home, name='home')
Class-based views
    1. Add an import:  from other_app.views import Home
    2. Add a URL to urlpatterns:  path('', Home.as_view(), name='home')
Including another URLconf
    1. Import the include() function: from django.urls import include, path
    2. Add a URL to urlpatterns:  path('blog/', include('blog.urls'))
"""
from django.contrib import admin
from django.urls import path
from cancerapp.views import *
from django.contrib.staticfiles.urls import staticfiles_urlpatterns
from django.views.generic import TemplateView
from django.conf import settings
from django.conf.urls.static import static

urlpatterns = [
    path('admin/', admin.site.urls),
    path('',index,name="index"),
    path('index/',index,name="index"),
    path('Registrationform/',Registrationform,name="Registrationform"),
    path('donated/',donated,name="donated"),
    path('doreceived/',doreceived,name="doreceived"),
    path('regaction/',regaction,name='regaction'),
    path('adminhome/',adminhome,name='adminhome'),
    path('Doctor/',Doctor,name="Doctor"),
    path('docaction/',docaction,name="docaction"),
    path('hospital/',hospital,name="hospital"),
    path('hosaction/',hosaction,name='hosaction'),
    path('Medicine/',Medicine,name="Medicine"),
    path('medaction/',medaction,name='medaction'),
    path('Stock/',Stock,name="Stock"),
    path('Stockaction/',Stockaction,name='Stockaction'),
    path('documents/',documents,name="documents"),
    path('docuaction/',docuaction,name='docuaction'),
    path('donor/',donor,name="donor"),
    path('donaction/',donaction,name="donaction"),
    path('donations/',donations,name="donations"),
    path('doaction/',doaction,name="doaction"),
    path('login/',login,name="login"),
    path('loginaction/',loginaction,name='loginaction'),
    path('viewuser/',viewuser,name="viewuser"),
    path('viewdonor/',viewdonor,name="viewdonor"),
    path('viewhospital/',viewhospital,name="viewhospital"),
    path('viewdoctor/',viewdoctor,name="viewdoctor"),
    path('viewdocuments/',viewdocuments,name="viewdocuments"),
    path('viewmedicine/',viewmedicine,name="viewmedicine"),
    path('deleteuser/',deleteuser,name="deleteuser"),
    path('deletemedicine/',deletemedicine,name="deletemedicine"),
    path('dhospital/',dhospital,name="dhospital"),
    path('updatehospital/',updatehospital,name="updatehospital"),
    path('updatehospitalaction/',updatehospitalaction,name="updatehospitalaction"),
    path('donorhome/',donorhome,name="donorhome"),
    path('approve/',approve,name="approve"),
    path('reject/',reject,name="reject"),
    path('accept/',accept,name="accept"),
    path('rej/',rej,name="rej"),
    path('doctorhome/',doctorhome,name="doctorhome"),
    path('request',request,name="request"),
    path('userhome/',userhome,name="userhome"),
    path('logout/',logout,name="logout"),
    path('cataction/',cataction,name="cataction"),
    path('deletecategory/',deletecategory,name="deletecategory"),
    path('patientrequest/',patientrequest,name="patientrequest"),
    path('approve1/',approve1,name="approve1"),
    path('reject1/',reject1,name="reject1"),
    path('apprpatients/',apprpatients,name="apprpatients"),
    path('mdonate/',mdonate,name="mdonate"),
    path('medsaction/',medsaction,name="medsaction"),
    path('fdonate/',fdonate,name="fdonate"),
    path('fdaction/',fdaction,name="fdaction"),
    path('donationhis/',donationhis,name="donationhis"),
     path('donationdone/',donationdone,name="donationdone"),
 path('consult/',consult,name="consult"),
  path('chat/',chat,name="chat"),
   path('dconsult1/',dconsult1,name="dconsult1"),
    path('dconsultact/',dconsultact,name="dconsultact"),
      path('chats/',chats,name="chats"),
       path('consultact/',consultact,name="consultact"),
   ]

