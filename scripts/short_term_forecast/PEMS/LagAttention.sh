#export CUDA_VISIBLE_DEVICES=0

model=LagAttention

seq_len=96
e_layers=2
down_sampling_layers=3
down_sampling_window=2
learning_rate=0.003
patience=10
daytime=48
gapdis=36
use_delay=False

python -u run.py \
  --task_name long_term_forecast \
  --is_training 1 \
  --root_path ../TimeMixer/data/PEMS/ \
  --data_path PEMS03.csv \
  --model_id PEMS03_$seq_len'_'96 \
  --model $model_name \
  --data PEMS \
  --features M \
  --seq_len $seq_len \
  --label_len 0 \
  --pred_len 96 \
  --d_model 16\
  --d_ff 32\
  --e_layers $e_layers \
  --d_layers 1 \
  --factor 3 \
  --enc_in 358 \
  --dec_in 358 \
  --c_out 358 \
  --var_num 358\
  --des 'test' \
  --itr 1 \
  --d_model $d_model \
  --d_ff $d_ff \
  --batch_size 10 \
  --train_epochs 10\
  --learning_rate $learning_rate \
  --train_epochs $train_epochs \
  --patience $patience \
  --down_sampling_layers $down_sampling_layers \
  --down_sampling_method avg \
  --down_sampling_window $down_sampling_window


python -u run.py \
  --task_name long_term_forecast \
  --is_training 1 \
  --root_path ../TimeMixer/data/PEMS/ \
  --data_path PEMS04.csv \
  --model_id PEMS04_$seq_len'_'192 \
  --model $model_name \
  --data PEMS \
  --features M \
  --seq_len $seq_len \
  --label_len 0 \
  --pred_len 192 \
  --d_model 16\
  --d_ff 32\
  --e_layers $e_layers \
  --d_layers 1 \
  --factor 3 \
  --enc_in 307 \
  --dec_in 307 \
  --c_out 307 \
  --var_num 307\
  --des 'test' \
  --itr 1 \
  --d_model $d_model \
  --d_ff $d_ff \
  --batch_size 128 \
  --train_epochs 10\
  --learning_rate $learning_rate \
  --train_epochs $train_epochs \
  --patience $patience \
  --down_sampling_layers $down_sampling_layers \
  --down_sampling_method avg \
  --down_sampling_window $down_sampling_window


python -u run.py \
  --task_name long_term_forecast \
  --is_training 1 \
  --root_path ../TimeMixer/data/PEMS/ \
  --data_path PEMS07.csv \
  --model_id PEMS07_$seq_len'_'336 \
  --model $model_name \
  --data PEMS \
  --features M \
  --seq_len $seq_len \
  --label_len 0 \
  --pred_len 336 \
  --d_model 16\
  --d_ff 32\
  --e_layers $e_layers \
  --d_layers 1 \
  --factor 3 \
  --enc_in 883 \
  --dec_in 883 \
  --c_out 883 \
  --var_num 883\
  --des 'test' \
  --itr 1 \
  --d_model $d_model \
  --d_ff $d_ff \
  --batch_size 128 \
  --train_epochs 20\
  --learning_rate $learning_rate \
  --train_epochs $train_epochs \
  --patience $patience \
  --down_sampling_layers $down_sampling_layers \
  --down_sampling_method avg \
  --down_sampling_window $down_sampling_window

python -u run.py \
  --task_name long_term_forecast \
  --is_training 1 \
  --root_path ../TimeMixer/data/PEMS/ \
  --data_path PEMS08.csv \
  --model_id PEMS08_$seq_len'_'720 \
  --model $model_name \
  --data PEMS \
  --features M \
  --seq_len $seq_len \
  --label_len 0 \
  --pred_len 720 \
  --d_model 32\
  --d_ff 64\
  --e_layers $e_layers \
  --d_layers 1 \
  --factor 3 \
  --enc_in 170 \
  --dec_in 170 \
  --c_out 170 \
  --var_num 170\
  --des 'test' \
  --itr 1 \
  --d_model $d_model \
  --d_ff $d_ff \
  --batch_size 128 \
  --train_epochs 20\
  --learning_rate $learning_rate \
  --train_epochs $train_epochs \
  --patience $patience \
  --down_sampling_layers $down_sampling_layers \
  --down_sampling_method avg \
  --down_sampling_window $down_sampling_window