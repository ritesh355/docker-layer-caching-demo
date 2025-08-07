# Step 1: Base image
FROM node:18

# Step 2: Working directory
WORKDIR /app

# Step 3: Copy package files and install dependencies
COPY package*.json ./
RUN npm install

# Step 4: Copy the rest of the application
COPY . .

# Step 5: Expose and run
EXPOSE 3000
CMD [ "npm", "start" ]

