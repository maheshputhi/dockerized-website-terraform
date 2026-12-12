
# Use lightweight Nginx base image
FROM nginx:alpine

# Copy HTML website into Nginx web directory
COPY index.html /usr/share/nginx/html/index.html

# Expose website port
EXPOSE 80
