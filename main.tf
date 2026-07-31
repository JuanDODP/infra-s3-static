# 1. Bucket S3 para la app de React
resource "aws_s3_bucket" "react_app_bucket" {
  bucket        = "site-${var.domain_name}"
  force_destroy = true # Permite destruir el bucket aunque contenga el build de React

  tags = {
    Name        = "React App S3 Site"
    Environment = var.environment
  }
}

# 2. Configurar el Bucket para Hosting de SPA (Single Page Application)
resource "aws_s3_bucket_website_configuration" "react_app_website" {
  bucket = aws_s3_bucket.react_app_bucket.id

  index_document {
    suffix = "index.html"
  }

  # Soporte para React Router: Redirige cualquier 404 al index.html principal
  error_document {
    key = "index.html"
  }
}

# 3. Desactivar el Bloqueo de Acceso Público
resource "aws_s3_bucket_public_access_block" "public_access" {
  bucket = aws_s3_bucket.react_app_bucket.id

  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}

# 4. Política de Lectura Pública (Public Read GetObject)
resource "aws_s3_bucket_policy" "public_read_policy" {
  bucket = aws_s3_bucket.react_app_bucket.id

  depends_on = [aws_s3_bucket_public_access_block.public_access]

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid       = "PublicReadGetObject"
        Effect    = "Allow"
        Principal = "*"
        Action    = "s3:GetObject"
        Resource  = "${aws_s3_bucket.react_app_bucket.arn}/*"
      }
    ]
  })
}

# 5. Output con el Endpoint público del Hosting
output "s3_website_endpoint" {
  description = "Endpoint generado por S3 para acceder a la aplicación de React"
  value       = aws_s3_bucket_website_configuration.react_app_website.website_endpoint
}