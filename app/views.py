from django.http import HttpResponse

def index(request):
    return HttpResponse("Python 开发部署实训作业")