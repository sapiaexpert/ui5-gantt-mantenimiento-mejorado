import Controller from "sap/ui/core/mvc/Controller";
import UIComponent from "sap/ui/core/UIComponent";
import AppComponent from "../Component";
import Model from "sap/ui/model/Model";
import ResourceModel from "sap/ui/model/resource/ResourceModel";
import ResourceBundle from "sap/base/i18n/ResourceBundle";
import Router from "sap/ui/core/routing/Router";
import History from "sap/ui/core/routing/History";

/**
 * @namespace ui5.gantt.mantenimiento.mejorado.controller
 */
export default abstract class BaseController extends Controller {
  
  public getRouter(): Router {
    return (this.getOwnerComponent() as AppComponent).getRouter();
  }

  public getModel(sName?: string): Model {
    return this.getView()?.getModel(sName) as Model;
  }

  public setModel(oModel: Model, sName?: string): void {
    this.getView()?.setModel(oModel, sName);
  }

  public getResourceBundle(): ResourceBundle {
    const oModel = this.getModel("i18n") as ResourceModel;
    return oModel.getResourceBundle() as ResourceBundle;
  }

  public getOwnerComponent(): AppComponent {
    return super.getOwnerComponent() as AppComponent;
  }

  public navTo(sName: string, oParameters?: object, bReplace?: boolean): void {
    this.getRouter().navTo(sName, oParameters, undefined, bReplace);
  }

  public onNavBack(): void {
    const oHistory = History.getInstance();
    const sPreviousHash = oHistory.getPreviousHash();

    if (sPreviousHash !== undefined) {
      window.history.go(-1);
    } else {
      this.getRouter().navTo("RouteMain", {}, undefined, true);
    }
  }
}
