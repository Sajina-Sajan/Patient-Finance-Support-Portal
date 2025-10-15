from django import forms
from django.forms import CharField
from cancerapp.models import pmodel

# ----------------------------------------------user registration-------------------------------------------------------------------------------------------------------------------			 
class pform(forms.Form):
	
	img = forms.FileField()
	type = forms.CharField(max_length=20)
	rqid = forms.CharField(max_length=20)
	class Meta:
		model = pmodel
		fields = ['img','type','rqid']
		
# ------------------------