FROM odoo:18

# Copy the module
COPY . /mnt/extra-addons/ds_limousine

# Install Python dependencies
COPY requirements.txt /tmp/requirements.txt
RUN pip install -r /tmp/requirements.txt --break-system-packages

# Copy Odoo config
COPY odoo.conf /etc/odoo/odoo.conf

EXPOSE 8069

CMD ["odoo", "--config=/etc/odoo/odoo.conf"]
