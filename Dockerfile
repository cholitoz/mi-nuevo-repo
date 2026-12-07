##Etapa de construccion - docker build
FROM python:3.13-slim
WORKDIR /app

COPY app.py .

##Etapa de ejecucion - docker run
EXPOSE 8000
CMD ["python", "app.py"]
