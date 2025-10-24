# Use an official Nginx image
FROM nginx:alpine

# Copy your React build files to Nginx web directory
COPY build /usr/share/nginx/html

# Expose port 80 for HTTP traffic
EXPOSE 80

# Start Nginx server
CMD ["nginx", "-g", "daemon off;"]