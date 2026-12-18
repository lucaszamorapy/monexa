"use client";

import { toCurrency, toDate } from "@/app/utils/functions/global";
import { ITransaction } from "@/app/utils/types/transactions";
import { Button } from "@/components/ui/button";
import { format } from "date-fns";
import { FileSpreadsheetIcon } from "lucide-react";
import { useState } from "react";
import { toast } from "sonner";
import type { WorkSheet } from "xlsx";

interface ITransactionExportExcelProps {
  transactions: ITransaction[];
}

const BRL_EXCEL_FORMAT = '"R$ "#,##0.00;-"R$ "#,##0.00;"R$ "0.00';

const formatInstallmentLabel = (transaction: ITransaction): string => {
  if (!transaction.installment) return "À vista";

  const current = transaction.installmentNumber ?? 1;
  const totalAmount = toCurrency(transaction.totalAmountIntallment ?? 0);
  return `${current}/${transaction.installment} (${totalAmount})`;
};

const TransactionExportExcel = ({
  transactions,
}: ITransactionExportExcelProps) => {
  const [isExporting, setIsExporting] = useState(false);

  const handleExport = async () => {
    if (transactions.length === 0) {
      toast.info("Não há transações na lista para exportar.");
      return;
    }

    setIsExporting(true);
    try {
      const XLSX = await import("xlsx");

      const headers = [
        "Tipo",
        "Categoria",
        "Método de Pagamento",
        "Situação",
        "Parcela",
        "Data",
        "Descrição",
        "Valor",
      ];

      let totalIncome = 0;
      let totalExpense = 0;

      const rows = transactions.map((transaction) => {
        const amount = Number(transaction.amount) || 0;
        if (transaction.type === "Entrada") {
          totalIncome += amount;
        } else if (transaction.type === "Despesa") {
          totalExpense += amount;
        }

        return [
          transaction.type,
          transaction.category,
          transaction.paymentMethod,
          transaction.situation,
          formatInstallmentLabel(transaction),
          format(toDate(transaction.date), "dd/MM/yyyy"),
          transaction.description ?? "",
          amount,
        ];
      });

      const netTotal = totalIncome - totalExpense;
      const lastDataRow = rows.length + 1;
      const incomeRowNumber = lastDataRow + 2;
      const expenseRowNumber = lastDataRow + 3;

      const sheetData: (string | number)[][] = [
        headers,
        ...rows,
        [],
        ["", "", "", "", "", "", "Total de Entradas", totalIncome],
        ["", "", "", "", "", "", "Total de Despesas", totalExpense],
        ["", "", "", "", "", "", "Total Geral (Saldo)", netTotal],
      ];

      const worksheet: WorkSheet = XLSX.utils.aoa_to_sheet(sheetData);

      // Aplica formato monetário e fórmulas de totalização na coluna de Valor (índice 7 = coluna H)
      for (let rowIndex = 1; rowIndex <= rows.length; rowIndex++) {
        const cellRef = XLSX.utils.encode_cell({ r: rowIndex, c: 7 });
        const cell = worksheet[cellRef];
        if (cell) {
          cell.t = "n";
          cell.z = BRL_EXCEL_FORMAT;
        }
      }

      const incomeCellRef = XLSX.utils.encode_cell({
        r: incomeRowNumber - 1,
        c: 7,
      });
      worksheet[incomeCellRef] = {
        t: "n",
        v: totalIncome,
        f: `SUMIF(A2:A${lastDataRow},"Entrada",H2:H${lastDataRow})`,
        z: BRL_EXCEL_FORMAT,
      };

      const expenseCellRef = XLSX.utils.encode_cell({
        r: expenseRowNumber - 1,
        c: 7,
      });
      worksheet[expenseCellRef] = {
        t: "n",
        v: totalExpense,
        f: `SUMIF(A2:A${lastDataRow},"Despesa",H2:H${lastDataRow})`,
        z: BRL_EXCEL_FORMAT,
      };

      const netCellRef = XLSX.utils.encode_cell({
        r: expenseRowNumber,
        c: 7,
      });
      worksheet[netCellRef] = {
        t: "n",
        v: netTotal,
        f: `H${incomeRowNumber}-H${expenseRowNumber}`,
        z: BRL_EXCEL_FORMAT,
      };

      // Ajusta largura das colunas automaticamente para evitar texto ou números cortados
      worksheet["!cols"] = headers.map((header, colIndex) => {
        const maxLength = sheetData.reduce((max, row) => {
          const rawValue = row[colIndex];
          if (rawValue === undefined || rawValue === null) return max;
          const displayLength =
            colIndex === 7 && typeof rawValue === "number"
              ? toCurrency(rawValue).length
              : String(rawValue).length;
          return Math.max(max, displayLength);
        }, header.length);

        return { wch: Math.min(Math.max(maxLength + 4, 12), 45) };
      });

      const workbook = XLSX.utils.book_new();
      XLSX.utils.book_append_sheet(workbook, worksheet, "Transações");

      const fileName = `transacoes-${format(new Date(), "yyyy-MM-dd")}.xlsx`;
      XLSX.writeFile(workbook, fileName);

      toast.success("Planilha Excel gerada com sucesso!");
    } catch (error) {
      toast.error(
        error instanceof Error
          ? error.message
          : "Erro ao gerar planilha Excel.",
      );
    } finally {
      setIsExporting(false);
    }
  };

  return (
    <Button
      type="button"
      variant="outline"
      size="sm"
      loading={isExporting}
      disabled={transactions.length === 0}
      onClick={handleExport}
      title={
        transactions.length === 0
          ? "Nenhuma transação para exportar"
          : "Exportar todas as transações da lista para Excel"
      }
    >
      {!isExporting && (
        <FileSpreadsheetIcon data-icon="inline-start" aria-hidden="true" />
      )}
      {isExporting ? "Gerando Excel..." : "Exportar Excel"}
    </Button>
  );
};

export default TransactionExportExcel;
