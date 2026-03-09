from django.http import HttpResponse

def home(request):
    return HttpResponse("<h1>🎉 热修改.</h1><p>这是来自 WSL + Docker 的实时响应。</p>")