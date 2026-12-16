# Keep the first zero

**Postal sorting** · [Watch the animated Workbench lesson](https://originchaindb.com/university/#3102) · [Market Store](https://originchaindb.com/university/animated/market-store/index.html#keep-the-first-zero)

**Can two zeros change a destination?** A sorting desk receives zone codes that look like numbers. Converting them to numbers would send two very different places into the same folder.

Treat each digit like a letter on a name tag. Even the zeros on the left have a job.

## Get the project

Use Python 3.12. The included sample is fictional. You can start with the offline preview without credentials.

```sh
git clone https://github.com/originchaindb/example-keep-the-first-zero.git
cd example-keep-the-first-zero
python3 -m venv .venv
source .venv/bin/activate
python run.py --check
```

On Windows activate the environment with `.venv\Scripts\Activate.ps1`. The preview uses SQLite in memory. For the actual OriginChainDB exercise, continue below.

## Sample data

The editable input is [sample.json](sample.json). Each row has a unique `id`.

| id | code | town |
| --- | --- | --- |
| A | 007 | Bay |
| B | 07 | Hill |
| C | 700 | Lake |

## Connect OriginChainDB

1. Create or choose a **development** database in [OriginChainDB](https://originchaindb.com/). Open **Connect** and copy its complete HTTPS database URL. Use a database access token that can create, insert into and read the sample table. Leave production data out of the exercise.
2. In a Bash or Zsh terminal, install the [Python SDK](https://github.com/originchaindb/originchaindb-python) and set the connection for this session. Paste the token at the hidden prompt. Keep it out of files and source control.

```sh
python -m pip install -r requirements.txt
export OC_URL='https://replace-with-the-database-address-from-Connect'
printf 'Database token > '
read -rs OC_TOKEN
echo
export OC_TOKEN
python run.py --live --load --check
```

3. The first load creates `unishop.zones` and inserts the sample. Rerun with `python run.py --live --check` to read it without loading again. If a load fails partway, inspect that table first and start the exercise in a fresh sandbox. The script never drops an existing table.
4. To follow along in Workbench instead, open SQL and run [workbench.sql](workbench.sql) one statement at a time. Skip CREATE and INSERT if the sample already exists.

## Read the results

### 1. Inspect the data

```sql
SELECT id, code
FROM unishop.zones
ORDER BY id;
```

Look closely at the first two values. One code uses three characters and the next uses two.

### 2. Answer the question

```sql
SELECT town
FROM unishop.zones
WHERE code = '007';
```

Match the quoted text with both leading zeros. Only Bay appears. Hill uses the shorter code.

```json
[
  {
    "town": "Bay"
  }
]
```

[expected.json](expected.json) contains both results captured on OriginChainDB. The check compares row values and counts without requiring a particular display order.


## Try a change

Try the shorter text. Keeping the code as text lets you tell the two towns apart.

Edit a local copy of `sample.json` and run `python run.py`. Leave off `--check` when you change the input. For a new connected run, use a fresh development database. Clear the terminal variables when you finish with `unset OC_TOKEN OC_URL`.
