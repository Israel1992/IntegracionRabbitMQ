package com.mq;

import org.springframework.amqp.rabbit.annotation.RabbitListener;
import org.springframework.stereotype.Component;

@Component
public class RabbitMQConsumer {

	 @RabbitListener(queues = RabbitMQConfig.QUEUE_NAME)
	    public void receiveMessage(String message) {
	        System.out.println("Mensaje recibido de RabbitMQ: " + message);
	    }
}
