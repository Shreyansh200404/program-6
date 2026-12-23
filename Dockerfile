#use the node image 
FROM node:20
#set the working directory
WORKDIR /app
#copy the package file
COPY package*.json ./
#install the dependencies
RUN npm install
#copy the application code
COPY . .
#expose the application port
EXPOSE 3000
#run the application
CMD ["npm", "start"]
