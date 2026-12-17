# **************************************************************************** #
#                                                                              #
#                                                         :::      ::::::::    #
#    sources.mk                                         :+:      :+:    :+:    #
#                                                     +:+ +:+         +:+      #
#    By: rperez-t <rperez-t@student.42belgium.be>   +#+  +:+       +#+         #
#                                                 +#+#+#+#+#+   +#+            #
#    Created: 2026/11/16 17:00:00 by rperez-t          #+#    #+#              #
#    Updated: 2026/12/09 19:50:00 by rperez-t         ###   ########.fr        #
#                                                                              #
# **************************************************************************** #

# One folder per program, each with its main() in main.go: computor/ for
# ./computor_v1, bonus/ for ./computor_v1_bonus. Then one folder per package,
# with files only: input/ reading the arguments, poly/ the reduced equation,
# numeric/ the arithmetic, equation/ the reduction of the parsed terms,
# formatter/ the printing and solver/ the solver, shared by both programs.
MANDATORY_DIR = computor
BONUS_DIR = bonus
INPUT_DIR = input
POLY_DIR = poly
NUMERIC_DIR = numeric
EQUATION_DIR = equation
FORMATTER_DIR = formatter
SOLVER_DIR = solver

INPUT_SRCS = input.go
POLY_SRCS = poly.go types.go
NUMERIC_SRCS = constants.go numeric.go scale.go
EQUATION_SRCS = equation.go types.go
FORMATTER_SRCS = coefficient.go formatter.go
SOLVER_SRCS = constants.go solve.go types.go

# ./computor_v1: its main() and the strict parser.
MANDATORY_SRCS = constants.go main.go parser.go

# ./computor_v1_bonus, which only make bonus builds: every one of its files
# starts with //go:build bonus_mode, so it is compiled with -tags bonus_mode
# only (BONUS_TAG), as a C bonus with -D BONUS_MODE=1. Its main(), free form
# entry (graded on its own), then the five features of the subject, one folder
# each: 1. entry mistakes, 2. fractions, 3. steps, 4. factored form, 5. check.
FREEFORM_DIR = $(BONUS_DIR)/freeform
MISTAKES_DIR = $(BONUS_DIR)/mistakes
FRACTIONS_DIR = $(BONUS_DIR)/fractions
STEPS_DIR = $(BONUS_DIR)/steps
FACTORED_DIR = $(BONUS_DIR)/factored
CHECK_DIR = $(BONUS_DIR)/check

BONUS_SRCS = main.go mode.go types.go
FREEFORM_SRCS = natural.go parser.go scanner.go types.go
MISTAKES_SRCS = colors.go constants.go mistakes.go types.go
FRACTIONS_SRCS = constants.go format.go
STEPS_SRCS = output.go
FACTORED_SRCS = factored.go factors.go
CHECK_SRCS = check.go constants.go

SRC_FILES = $(addprefix $(INPUT_DIR)/,$(INPUT_SRCS)) \
            $(addprefix $(POLY_DIR)/,$(POLY_SRCS)) \
            $(addprefix $(NUMERIC_DIR)/,$(NUMERIC_SRCS)) \
            $(addprefix $(EQUATION_DIR)/,$(EQUATION_SRCS)) \
            $(addprefix $(FORMATTER_DIR)/,$(FORMATTER_SRCS)) \
            $(addprefix $(SOLVER_DIR)/,$(SOLVER_SRCS))

BONUS_SRC_FILES = $(addprefix $(BONUS_DIR)/,$(BONUS_SRCS)) \
            $(addprefix $(FREEFORM_DIR)/,$(FREEFORM_SRCS)) \
            $(addprefix $(MISTAKES_DIR)/,$(MISTAKES_SRCS)) \
            $(addprefix $(FRACTIONS_DIR)/,$(FRACTIONS_SRCS)) \
            $(addprefix $(STEPS_DIR)/,$(STEPS_SRCS)) \
            $(addprefix $(FACTORED_DIR)/,$(FACTORED_SRCS)) \
            $(addprefix $(CHECK_DIR)/,$(CHECK_SRCS))

SHARED_FILES = $(addprefix $(SRC_DIR)/,$(SRC_FILES))
MANDATORY_FILES = $(SHARED_FILES) $(addprefix $(SRC_DIR)/$(MANDATORY_DIR)/,$(MANDATORY_SRCS))
BONUS_FILES = $(SHARED_FILES) $(addprefix $(SRC_DIR)/,$(BONUS_SRC_FILES))
