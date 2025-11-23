package com.pack1;

import javax.servlet.annotation.WebListener;
import javax.servlet.http.HttpSessionAttributeListener;
import javax.servlet.http.HttpSessionBindingEvent;
import javax.servlet.http.HttpSessionEvent;
import javax.servlet.http.HttpSessionListener;


@WebListener
public class SessionListener implements HttpSessionListener,HttpSessionAttributeListener
{
	public void sessionCreated(HttpSessionEvent hse)
	{
		System.out.println("Session Object Created");
	}
	
	public void sessionDestroyed(HttpSessionEvent hse)
	{
		System.out.println("Session Object Destroyed");
	}
	
	public void attributeAdded(HttpSessionBindingEvent hsbe)
	{
		System.out.println("Attribute added to the sesson : "+hsbe.getName());
	}
	
	public void attributeRemoved(HttpSessionBindingEvent hsbe)
	{
		System.out.println("Attribute removed from the Session ");
	}

}
