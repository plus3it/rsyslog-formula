# -*- coding: utf-8 -*-
# vim: ft=sls

{#- Get the `tplroot` from `tpldir` #}
{%- set tplroot = tpldir.split('/')[0] %}
{%- set sls_service_clean = tplroot ~ '.service.clean' %}
{%- from tplroot ~ "/map.jinja" import mapdata as rsyslog with context %}
{%- set loghost_dict = rsyslog.get('remote_hosts', {}) %}

include:
  - {{ sls_service_clean }}

{#- Remove the files that `config/file.sls` writes, one per remote host #}
{%- for loghost in loghost_dict %}

rsyslog-config-clean-{{ loghost }}-absent:
  file.absent:
    - name: '{{ rsyslog.config_dir }}/{{ loghost }}.conf'
    - require:
      - sls: {{ sls_service_clean }}
{%- endfor %}
