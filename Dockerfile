FROM node:18-alpine

WORKDIR /app

# Copy package files and install dependencies
COPY package.json ./
RUN npm install

# Copy all project files
COPY . .

# Set environment variable for frontend
ENV NEXT_PUBLIC_API_URL=http://backend:5000

# Build the Next.js app
RUN npm run build

# Expose port
EXPOSE 3000

# Start the app
CMD ["npm", "start"]
