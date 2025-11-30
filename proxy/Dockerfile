FROM nginxinc/nginx-unprivileged:1-alpine

COPY ./default.conf /etc/nginx/conf.d/default.conf
COPY ./gunicorn_params /etc/nginx/gunicorn_params

USER root 

RUN mkdir -p /vol/static
RUN chmod 755 /vol/static

USER nginx