FROM public.ecr.aws/lambda/python:3.12            #base from ecr registry #
COPY app.py ${LAMBDA_TASK_ROOT}/         #Docker copies app.py into /var/task/ inside the container #
CMD ["app.handler"]