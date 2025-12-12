# Use official Node image
FROM node:18

# Set working directory
WORKDIR /app

# Copy package.json and package-lock.json first
COPY package*.json ./

# Install dependencies
RUN npm install --legacy-peer-deps

# Copy rest of the project
COPY . .

# Compile the contract
RUN npx hardhat compile

# Default command: run tests
CMD ["npx", "hardhat", "test"]
