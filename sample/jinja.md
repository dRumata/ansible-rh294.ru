https://template.ispx.co/?mode=jinja2
https://dewbase.com/tools/jinja2/


### jinja file
```j2
hostname {{ hostname }}
{% for vlan in vlans %}
vlan {{ vlan }}
{% endfor %}
{{ (var1 / 10) }}
```

### var file 
```yml
hostname: myhost
vlans:
    - 10
    - 20
    - 30
var1: 100
```

### Solution Explanation

You have two files:
1. **Jinja template file (`sample/jinja.j2`)**: 
   - This file contains placeholders and control structures (like loops) that will be replaced with actual values from the variable file.
   - It uses Jinja2 syntax to define how the output should look based on the provided variables.
2. **Variable file (`sample/jinja_vars.yml`)**:
   - This file contains the actual values that will be used to replace the placeholders in the Jinja template.  
   - The variables defined here include `hostname`, a list of `vlans`, and a numeric variable `var1`.
   - When the Jinja template is rendered with the variables from the YAML file, it will produce an output that includes the hostname, a list of VLANs, and the result of dividing `var1` by 10.
  
### Resulting output
```text
hostname myhost
vlan 10
vlan 20
vlan 30
10.0
```