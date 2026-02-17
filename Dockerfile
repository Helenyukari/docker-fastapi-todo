## iamgem de base
FROM python:3.11-slim

##pasta dentro do container
WORKDIR /app

##adiciona o arquivo de dependencias para dentro do container
COPY requirements.txt .

##instala as dependencias do projeto
RUN pip install --no-cache-dir -r requirements.txt

## adiciona o codigo do projeto para dentro do container
COPY ./app ./app

## comando para rodar a aplicação
CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000"]