from airflow import DAG
from airflow.operators.bash import BashOperator
from datetime import datetime

default_args  = {
	'owner': 'anurag',
	'start_date': datetime(2024, 1, 1),
}

with DAG(
	dag_id='instacart_dbt_pipeline',
	default_args=default_args,
	schedule_interval='@daily',
	catchup=False,
) as dag:
	
	dbt_run = BashOperator(
		task_id='dbt',
		bash_command='cd /opt/airflow/dbt_project && dbt run'
	)
	dbt_test = BashOperator(
		task_id='dbt_test',
		bash_command='cd /opt/airflow/dbt_project && dbt test'
	)
dbt_run >> dbt_test