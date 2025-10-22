import UIComponent from "sap/ui/core/UIComponent";
import JSONModel from "sap/ui/model/json/JSONModel";
import Device from "sap/ui/Device";

/**
 * @namespace ui5.gantt.mantenimiento.mejorado
 */
export default class Component extends UIComponent {
  public static metadata = {
    manifest: "json"
  };

  public init(): void {
    // Call base init
    super.init();

    // Initialize router
    this.getRouter().initialize();

    // Set device model
    const oDeviceModel = new JSONModel(Device);
    oDeviceModel.setDefaultBindingMode("OneWay");
    this.setModel(oDeviceModel, "device");

    // Set app model for UI state
    const oAppModel = new JSONModel({
      busy: false,
      totalOrders: 0,
      lastUpdate: "",
      dateFrom: null,
      dateTo: null
    });
    this.setModel(oAppModel, "appModel");
  }

  /**
   * Get content density class based on device
   */
  public getContentDensityClass(): string {
    if (!Device.support.touch) {
      return "sapUiSizeCompact";
    }
    return "sapUiSizeCozy";
  }
}
