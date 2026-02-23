tar -xzf php-8.4.18.tar.gz
cd php-8.4.18

sudo pacman -Syu
sudo pacman -S base-devel autoconf bison re2c libxml2 sqlite \
  libpng libjpeg-turbo freetype2 libwebp libxpm \
  postgresql-libs mariadb-libs \
  curl openssl libxslt oniguruma \
  gcc make libzip pkg-config
  
  
./configure \
  --prefix=/usr/local/php84 \
  --with-config-file-path=/usr/local/php84/etc \
  --enable-mbstring \
  --with-curl \
  --with-openssl \
  --with-zlib \
  --enable-gd \
  --with-freetype \
  --with-jpeg \
  --with-webp \
  --with-xpm \
  --enable-bcmath \
  --enable-exif \
  --enable-pcntl \
  --enable-sockets \
  --enable-soap \
  --enable-xml \
  --with-pdo-mysql \
  --with-mysqli \
  --with-pdo-pgsql \
  --with-pgsql \
  --with-zip \
  --with-bz2 \
  --enable-intl \
  --with-xsl \
  --enable-opcache \
  --enable-fpm \
  --with-fpm-user=http \
  --with-fpm-group=http
  
  
make -j$(nproc)

# Install
sudo make install








