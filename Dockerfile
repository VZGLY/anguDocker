FROM node:latest AS build

WORKDIR /src

RUN npm install -g @angular/cli

COPY package*.json .

RUN npm install

COPY . .

RUN ng build

FROM httpd:2.4.65 AS final

COPY --from=build /src/dist/anguDocker/browser /usr/local/apache2/htdocs

EXPOSE 80

