import { getAllTransactionsByFilter } from "@/app/_actions/transactions";
import { SearchParams } from "@/app/utils/types/global";
import { ITransaction } from "@/app/utils/types/transactions";
import { DataTable } from "@/components/ui/data-table";
import { transactionColumns } from "./transaction-columns";
import TransactionExportExcel from "./transaction-export-excel";

const TransactionList = async ({
  searchParams,
}: {
  searchParams: SearchParams;
}) => {
  const filters = await searchParams;
  let transactions: ITransaction[] = [];
  transactions = await getAllTransactionsByFilter(filters);

  return (
    <>
      <div className="flex flex-wrap items-center justify-between gap-2">
        {transactions.length >= 0 && (
          <span className="text-muted-foreground">
            Total de transações: {transactions.length}
          </span>
        )}
        <TransactionExportExcel transactions={transactions} />
      </div>
      <DataTable data={transactions} columns={transactionColumns} />
    </>
  );
};

export default TransactionList;
