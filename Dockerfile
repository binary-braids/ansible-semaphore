FROM semaphoreui/semaphore:v2.20.26@sha256:354676eb4ccf7e0cf136a68bbe59d1bce1dce63d286af84cb212177eecb6e33e

USER root 

RUN apk add --no-cache build-base libffi-dev openssl-dev python3-dev krb5 krb5-dev && \
    rm -rf /var/cache/apk/*

RUN pip install pywinrm[kerberos] netaddr

USER semaphore