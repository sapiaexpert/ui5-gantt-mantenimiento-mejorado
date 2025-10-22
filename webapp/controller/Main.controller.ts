import BaseController from "./BaseController";
import MessageBox from "sap/m/MessageBox";
import MessageToast from "sap/m/MessageToast";
import JSONModel from "sap/ui/model/json/JSONModel";
import ODataModel from "sap/ui/model/odata/v2/ODataModel";
import DateFormat from "sap/ui/core/format/DateFormat";

/**
 * @namespace ui5.gantt.mantenimiento.mejorado.controller
 */
export default class Main extends BaseController {
  private _oDataModel: JSONModel | null = null;
  private _allOrdersCache: any[] = [];

  public onInit(): void {
    // Initialize local data model
    this._oDataModel = new JSONModel({
      orders: [],
      ganttData: [],
      statistics: {
        totalOrders: 0,
        lastUpdate: ""
      }
    });
    this.setModel(this._oDataModel, "dataModel");

    // Load initial data
    this._loadMaintenanceOrders();
  }

  /**
   * Carga órdenes de mantenimiento desde OData
   * IMPORTANTE: NO usar $orderby sin verificar metadata
   * Usar $top para limitar resultados iniciales
   */
  private _loadMaintenanceOrders(): void {
    const oModel = this.getModel() as ODataModel;
    const oAppModel = this.getModel("appModel") as JSONModel;

    oAppModel.setProperty("/busy", true);

    // ⚠️ NO usar $orderby - filtrar en cliente
    // Usamos $top para limitar carga inicial
    oModel.read("/MaintenanceOrder", {
      urlParameters: {
        $top: "200"  // Limitar a 200 registros iniciales
      },
      success: (oData: any) => {
        const aOrders = oData.results || [];
        
        // Guardar en cache para filtros
        this._allOrdersCache = aOrders;
        
        // Procesar datos
        this._processOrders(aOrders);
        
        // Update statistics
        const sNow = DateFormat.getDateTimeInstance().format(new Date());
        oAppModel.setProperty("/totalOrders", aOrders.length);
        oAppModel.setProperty("/lastUpdate", sNow);
        oAppModel.setProperty("/busy", false);

        MessageToast.show(`${aOrders.length} órdenes cargadas exitosamente`);
      },
      error: (oError: any) => {
        oAppModel.setProperty("/busy", false);
        MessageBox.error("Error al cargar órdenes de mantenimiento");
        console.error("OData Error:", oError);
      }
    });
  }

  /**
   * Procesa órdenes y prepara datos para Gantt
   */
  private _processOrders(aOrders: any[]): void {
    // Filtrar órdenes con fechas válidas
    const aValidOrders = aOrders.filter((order: any) => {
      return order.MaintOrdBasicStartDate && order.MaintOrdBasicEndDate;
    });

    // Ordenar por fecha en CLIENTE (NO en servidor)
    aValidOrders.sort((a: any, b: any) => {
      const dateA = new Date(a.MaintOrdBasicStartDate).getTime();
      const dateB = new Date(b.MaintOrdBasicStartDate).getTime();
      return dateA - dateB;
    });

    // Preparar datos para Gantt
    const aGanttData = aValidOrders.map((order: any) => {
      const startDate = new Date(order.MaintOrdBasicStartDate);
      const endDate = new Date(order.MaintOrdBasicEndDate);
      const duration = Math.ceil((endDate.getTime() - startDate.getTime()) / (1000 * 3600 * 24));

      // Determinar color por prioridad
      let color = "#0070F2"; // Azul por defecto
      let statusState = "None";
      
      if (order.MaintPriority === "1") {
        color = "#FF0000"; // Rojo para prioridad 1
        statusState = "Error";
      } else if (order.MaintPriority === "2") {
        color = "#FF8800"; // Naranja para prioridad 2
        statusState = "Warning";
      }

      return {
        id: order.MaintenanceOrder,
        orderId: order.MaintenanceOrder,
        description: order.MaintenanceOrderDesc || "Sin descripción",
        priority: order.MaintPriority || "9",
        statusState: statusState,
        startDate: startDate,
        endDate: endDate,
        duration: duration,
        equipment: order.Equipment || "",
        equipmentName: order.EquipmentName || "",
        responsible: order.MaintOrdPersonResponsible || "",
        plant: order.MaintenancePlant || "",
        orderType: order.MaintenanceOrderType || "",
        color: color,
        // Para el modelo Gantt
        StartDate: startDate.toISOString(),
        EndDate: endDate.toISOString()
      };
    });

    // Actualizar modelo
    this._oDataModel?.setProperty("/orders", aValidOrders);
    this._oDataModel?.setProperty("/ganttData", aGanttData);
    this._oDataModel?.setProperty("/statistics/totalOrders", aValidOrders.length);
    this._oDataModel?.setProperty("/statistics/lastUpdate", DateFormat.getDateTimeInstance().format(new Date()));
  }

  /**
   * Filtrar por rango de fechas (EN CLIENTE)
   */
  public onFilterByDate(): void {
    const oDateFrom = this.byId("dateFrom") as any;
    const oDateTo = this.byId("dateTo") as any;

    const dateFrom = oDateFrom?.getDateValue();
    const dateTo = oDateTo?.getDateValue();

    if (!dateFrom || !dateTo) {
      MessageToast.show("Seleccione ambas fechas");
      return;
    }

    if (dateFrom > dateTo) {
      MessageBox.error("La fecha inicial debe ser menor a la fecha final");
      return;
    }

    // Filtrar EN CLIENTE (JavaScript) desde el cache
    const aFiltered = this._allOrdersCache.filter((order: any) => {
      const orderDate = new Date(order.MaintOrdBasicStartDate);
      return orderDate >= dateFrom && orderDate <= dateTo;
    });

    // Reprocesar con datos filtrados
    this._processOrders(aFiltered);

    MessageToast.show(`${aFiltered.length} órdenes en el rango seleccionado`);
  }

  /**
   * Limpiar filtros
   */
  public onClearFilters(): void {
    const oDateFrom = this.byId("dateFrom") as any;
    const oDateTo = this.byId("dateTo") as any;

    oDateFrom?.setValue("");
    oDateTo?.setValue("");

    // Restaurar desde cache
    this._processOrders(this._allOrdersCache);
    
    MessageToast.show("Filtros limpiados");
  }

  /**
   * Refrescar datos
   */
  public onRefresh(): void {
    this._loadMaintenanceOrders();
  }

  /**
   * Exportar a Excel (placeholder para futuro)
   */
  public onExport(): void {
    MessageToast.show("Función de exportación en desarrollo");
  }
}
