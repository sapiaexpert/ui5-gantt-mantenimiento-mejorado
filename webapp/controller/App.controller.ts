import BaseController from "./BaseController";

/**
 * @namespace ui5.gantt.mantenimiento.mejorado.controller
 */
export default class App extends BaseController {
  public onInit(): void {
    // Apply content density
    this.getView()?.addStyleClass(this.getOwnerComponent().getContentDensityClass());
  }
}
