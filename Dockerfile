FROM node:lts-alpine

# Switch to the "node" user (UID 1000) as required by Hugging Face Spaces
USER node

# Set home to the user's home directory
ENV HOME=/home/node PATH=/home/node/.local/bin:$PATH

# Set working directory to user's home
WORKDIR /home/node/app

# Copy package files with correct ownership
COPY --chown=node:node package*.json ./

# Install dependencies
RUN npm install

# Copy application code with correct ownership
COPY --chown=node:node . .

# Use port 7860 (required by Hugging Face Spaces)
EXPOSE 7860

# Start the application
CMD ["npm", "start"]