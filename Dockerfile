FROM ubuntu:22.04

RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates curl gnupg && rm -rf /var/lib/apt/lists/*

#RUN curl -fsSL https://packages.microsoft.com/keys/microsoft.asc | gpg --dearmor -o /usr/share/keyrings/microsoft.gpg && \
#    echo "deb [arch=amd64 signed-by=/usr/share/keyrings/microsoft.gpg] https://packages.microsoft.com/ubuntu/22.04/prod jammy main" > /etc/apt/sources.list.d/microsoft.list

#COPY amazon-corretto-24.0.2.12.1-linux-x64.tar.gz /tmp/amazon-corretto-24.0.2.12.1-linux-x64.tar.gz
#RUN wget -O /tmp/amazon-corretto-24.0.2.12.1-linux-x64.tar.gz https://corretto.aws/downloads/resources/24.0.2.12.1/amazon-corretto-24.0.2.12.1-linux-x64.tar.gz
RUN curl -fsSL https://corretto.aws/downloads/resources/24.0.2.12.1/amazon-corretto-24.0.2.12.1-linux-x64.tar.gz -o /tmp/amazon-corretto-24.0.2.12.1-linux-x64.tar.gz
RUN tar -xzf /tmp/amazon-corretto-24.0.2.12.1-linux-x64.tar.gz -C /opt
RUN rm /tmp/amazon-corretto-24.0.2.12.1-linux-x64.tar.gz

RUN ln -sf /opt/amazon-corretto-24.0.2.12.1-linux-x64/bin/java /usr/local/bin/java

RUN java -version
CMD ["java","-version"]
 
