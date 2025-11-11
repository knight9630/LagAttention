#export CUDA_VISIBLE_DEVICES=0

model=LagAttention

seq_len=36
e_layers=2
down_sampling_layers=3
down_sampling_window=2
learning_rate=0.01
patience=10
daytime=12
gapdis=6

python -u run.py \
  --task_name long_term_forecast \
  --is_training 1 \
  --root_path ../TimeMixer/data/illness/ \
  --data_path national_illness.csv \
  --model_id ili_36_24 \
  --model $model_name \
  --data custom \
  --features M \
  --seq_len $seq_len \
  --label_len 0 \
  --pred_len 24 \
  --d_model 128\
  --d_ff 256\
  --e_layers $e_layers \
  --d_layers 1 \
  --factor 3 \
  --enc_in 7 \
  --dec_in 7 \
  --c_out 7 \
  --var_num 7\
  --des 'test' \
  --itr 1 \
  --d_model $d_model \
  --d_ff $d_ff \
  --batch_size 64 \
  --train_epochs 50\
  --learning_rate $learning_rate \
  --train_epochs $train_epochs \
  --patience $patience \
  --down_sampling_layers $down_sampling_layers \
  --down_sampling_method avg \
  --down_sampling_window $down_sampling_window

