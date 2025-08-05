# **************************************************************************** #
#                                                                              #
#                                                         :::      ::::::::    #
#    Makefile                                           :+:      :+:    :+:    #
#                                                     +:+ +:+         +:+      #
#    By: roversch <roversch@student.42.fr>          +#+  +:+       +#+         #
#                                                 +#+#+#+#+#+   +#+            #
#    Created: 2024/10/22 15:49:19 by roversch          #+#    #+#              #
#    Updated: 2025/08/05 12:07:56 by roversch         ###   ########.fr        #
#                                                                              #
# **************************************************************************** #

NAME		= libft.a

OBJ_DIR		= obj
PRINTF_DIR	= printf/source
GNL_DIR		= get_next_line/source

CC			= cc
CFLAGS		= -Wall -Wextra -Werror
INCLUDE		= -I printf/include -I get_next_line/include

# Libft
SRC = ft_atoi.c ft_atol.c ft_bzero.c ft_calloc.c ft_isalnum.c ft_isalpha.c \
ft_isascii.c ft_isdigit.c ft_isprint.c ft_itoa.c ft_memchr.c ft_memcmp.c \
ft_memcpy.c ft_memmove.c ft_memset.c ft_putchar_fd.c ft_putendl_fd.c \
ft_putnbr.c ft_putnbr_fd.c ft_putstr.c ft_putstr_fd.c ft_split.c \
ft_strchr.c ft_striteri.c ft_strdup.c ft_strjoin.c ft_strlcat.c \
ft_strlcpy.c ft_strlen.c ft_strmapi.c ft_strncmp.c ft_strnstr.c \
ft_strrchr.c ft_strtrim.c ft_substr.c ft_tolower.c ft_toupper.c \
ft_lstnew.c ft_lstadd_front.c ft_lstsize.c ft_lstlast.c \
ft_lstadd_back.c ft_lstdelone.c ft_lstclear.c ft_lstiter.c
OBJ = $(SRC:%.c=$(OBJ_DIR)/%.o)

# Printf
PRINTF_SRC = ft_printf.c printf_base10.c printf_base16.c printf_chars.c
PRINTF_OBJ = $(PRINTF_SRC:%.c=$(OBJ_DIR)/%.o)

# Get_next_line
GNL_SRC = get_next_line.c get_next_line_utils.c
GNL_OBJ = $(GNL_SRC:%.c=$(OBJ_DIR)/%.o)

# All object files
ALL_OBJ = $(OBJ) $(PRINTF_OBJ) $(GNL_OBJ)

all: $(NAME)

$(NAME): $(ALL_OBJ)
	ar rc $(NAME) $(ALL_OBJ)

$(OBJ_DIR):
	mkdir -p $(OBJ_DIR)

# Libft obj
$(OBJ_DIR)/%.o: %.c | $(OBJ_DIR)
	$(CC) -c $(CFLAGS) -o $@ $< $(INCLUDE)

# Printf obj
$(OBJ_DIR)/%.o: $(PRINTF_DIR)/%.c | $(OBJ_DIR)
	$(CC) -c $(CFLAGS) -o $@ $< $(INCLUDE)

# Get_next_line obj
$(OBJ_DIR)/%.o: $(GNL_DIR)/%.c | $(OBJ_DIR)
	$(CC) -c $(CFLAGS) -o $@ $< $(INCLUDE)

clean:
	rm -rf $(OBJ_DIR)

fclean: clean
	rm -f $(NAME) $(NAME_B)

re: fclean all

.PHONY: all clean fclean re