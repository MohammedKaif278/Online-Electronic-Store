package com.pack1;

import javax.servlet.ServletRequestAttributeEvent;
import javax.servlet.ServletRequestAttributeListener;
import javax.servlet.ServletRequestEvent;
import javax.servlet.ServletRequestListener;
import javax.servlet.annotation.WebListener;

//@WebListener
public class RequestListener implements ServletRequestListener,ServletRequestAttributeListener
{
	public void requestInitialized(ServletRequestEvent sre)
	{
		System.out.println("Request Object Created");
	}
	
	public void requestDestroyed(ServletRequestEvent sre)
	{
		System.out.println("Request object destroyed");
	}
	
	public void attributeAdded(ServletRequestAttributeEvent srae)
	{
		System.out.println("Attribute added : "+srae.getName() );
	}
	
	public void attributeRemoved(ServletRequestAttributeEvent srae)
	{
		System.out.println("Attribute Removed");
	}
}
