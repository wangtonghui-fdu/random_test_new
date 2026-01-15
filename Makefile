# Phony targets
.PHONY: all clean remote error run real_all

#做随机测试的时候的指令次数
INSTR_TIME ?= 1000
# 获取当前 Makefile 所在的目录（绝对路径）
MAKEFILE_PATH := $(abspath $(lastword $(MAKEFILE_LIST)))
MAKEFILE_DIR := $(dir $(MAKEFILE_PATH))

# 仿真的脚本文件夹，里面要有simulator_step13和log_level3.py
SIMULATOR_DIR := $(MAKEFILE_DIR)simulator/
# SIM_CONFIG := -c qx320f034
SIM_CONFIG := -c cla
SIM := $(SIMULATOR_DIR:%/=%)/simulator_step13 $(SIM_CONFIG)

# 工具链目录
# 注意：MAKEFILE_DIR 通常已经包含尾部斜杠，因此这里去掉开头斜杠以避免 //
TOOLCHAIN_DIR := $(MAKEFILE_DIR)toolchains/
REMOTE_DIR := $(MAKEFILE_DIR)remote/
TEST_DIR := $(MAKEFILE_DIR)test/

# 默认的测试指令名字和远程文件名字
DEFAULT_NAME := random
REMOTE_NAME  := random

# 默认执行，直接进行随机打包测试，指令次数为INSTR_TIME
random:
	$(MAKE) real_all instr_name=$(DEFAULT_NAME) instr_time=$(INSTR_TIME)

#执行all，要求输入测试指令名字和测试次数
all:
	@read -p "Please enter instruction name (instr_name): " instr_name; \
	read -p "Please enter instruction time (instr_time): " instr_time; \
	echo "Got instr_name=$$instr_name and instr_time=$$instr_time"; \
	$(MAKE) real_all instr_name="$$instr_name" instr_time="$$instr_time"

real_all:
	@echo "Processing with instr_name=$(instr_name) and instr_time=$(instr_time)"
	# 确保生成目录存在
	@mkdir -p $(TEST_DIR)
	@mkdir -p $(REMOTE_DIR)
	@mkdir -p ./tmp
	
	# 生成指令
	@(cd instr_generate && python3 main.py $(instr_name) $(instr_time))
	
	# 拷贝生成的 .s 文件到 test 目录
	cp $(MAKEFILE_DIR)instr_generate/generate/$(instr_name).s $(TEST_DIR)
	
	# 切换回主目录执行脚本
	cd $(MAKEFILE_DIR)
	
	# 执行 remote_start 脚本 (确保目标文件夹已存在)
	./script/remote_start.sh $(TEST_DIR)$(instr_name).s $(MAKEFILE_DIR)instr_generate/txt/start2.s $(REMOTE_DIR)$(REMOTE_NAME).s
	
	# 编译与仿真
	./build.sh -t $(instr_name) -d $(TOOLCHAIN_DIR)
	
	# 切换到tmp目录执行仿真，确保生成的中间文件(log, memory等)在tmp中
	cd ./tmp && $(SIM) ./$(instr_name).dat -l
	
	# 分析日志，日志文件现在位于tmp目录
	python3 $(SIMULATOR_DIR)log_level3.py $(MAKEFILE_DIR)tmp/simulator.log
	
	# 仿真结束后清理tmp目录下的临时文件
	rm -f $(MAKEFILE_DIR)tmp/simulator.log $(MAKEFILE_DIR)tmp/memory $(MAKEFILE_DIR)tmp/*.txt

remote:
	# 确保目录存在
	@mkdir -p $(REMOTE_DIR)
	# 确保 config 目录存在，使用相对路径创建 ftp.txt，避免脚本因找不到路径报错
	@mkdir -p ./config
	@touch ./config/ftp.txt
	cp gr_trace.txt $(REMOTE_DIR) 
	@./script/upload.sh

# 把当前的test里面的文件作为出错用例汇总到ERROR文件夹
error:
	@./script/copy_with_timestamp.sh

run:
	# 确保相关目录存在
	@mkdir -p $(REMOTE_DIR)
	@mkdir -p $(TEST_DIR)
	
	./build.sh -t random -d $(MAKEFILE_DIR)toolchains
	@$(SIM) ./tmp/random.dat -l
	
	@./script/remote_start.sh $(TEST_DIR)random.s $(MAKEFILE_DIR)instr_generate/txt/start2.s $(REMOTE_DIR)random.s
	
	python3 $(SIMULATOR_DIR)log_level3.py $(MAKEFILE_DIR)simulator.log
	cp gr_trace.txt $(REMOTE_DIR) 

clean:
	@echo "Cleaning up..."
	rm -f *.txt *.log memory
	rm -rf ./tmp
	# 可选：清理生成的文件，根据需求取消注释
	# rm -f $(REMOTE_DIR)*.s