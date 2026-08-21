FROM frappe/erpnext:v15.119.0
USER root
COPY . /home/frappe/frappe-bench/apps/tevkifat
RUN chown -R frappe:frappe /home/frappe/frappe-bench/apps/tevkifat
USER frappe
RUN cd /home/frappe/frappe-bench && ./env/bin/pip install -e apps/tevkifat --no-cache-dir
