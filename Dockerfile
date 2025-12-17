FROM python:3.13-alpine

ENV PYTHONUNBUFFERED=1

COPY ./requirements.txt /requirements.txt
RUN apk add --update --no-cache --virtual .tmp gcc libc-dev linux-headers
RUN pip install -r /requirements.txt
RUN apk del .tmp

RUN mkdir /app
COPY ./backend/personalwebsite /backend/personalwebsite
WORKDIR /backend/personalwebsite 

RUN mkdir -p /vol/web/media
RUN mkdir -p /vol/web/static

# Here we create a new user, this is the user that will run the webserver. In the event the webapp is hacked
# They will only only be this user and not admin user. 
RUN adduser -D user
RUN chown -R user:user /vol
RUN chmod -R 755 /vol/web
USER user

CMD ["gunicorn", "--bind", ":8000", "--workers", "4", "--threads", "2", "personalwebsite.wsgi:application"]