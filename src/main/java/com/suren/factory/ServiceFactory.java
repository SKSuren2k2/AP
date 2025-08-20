package com.suren.factory;

import com.suren.facade.Userfacade;

public class ServiceFactory {
    public static Userfacade getUserService() {
        return new Userfacade();
    }
}
