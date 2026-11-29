Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795946663;
	b=05iTLzbE2BffJ0KTVTQ48cKPjtUY8w/jG7AOvy5P2bStzQVPKjDPdARGoEZIifwcMOZV
	 9S5gKJo9dsA0N/DuqNxXSoU8cu4/129RbyzxiSdp2mM1A8Rwhq0uXdCW1SrfTdym3Idr0
	 WIiUvukosqX2uiRQBRO0ZxzIAo9+8AC8iq/aQQwkZnMwfMuqxi/m71SxIhbSArIxMku3a
	 XtypkQv0MinzzAAnM2+r7Fr7aLTQqzJKCXaFACSceyp+x82FfnrmqMC5M868pbVY7iF8K
	 2wx9FooCXh0m8JfRbeHrX+CfDUP+9oEnyEqgaBLONceXOvkxI2BD0kFct6Rr0xwNnGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795946663;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=06+NPpqn5G8Ro/Gm5QXDgo5VblblhgCPMQPCIgaBL/k=;
	b=PgOWapDe4VIPAZDYHg4T3E1H2uzi8/yJ3X5xVeCErQEaE1Uq9CR1bCqOtnPzL9edpQWJ
	 abbI7X7awbyVWF5MQZ3xEOjog3iDHbP3YhckzKeTzzF6c2ZN4qAzjO2oIS+mQBxDKycV1
	 Y9dvtg3CzdWRPPBG/i3E1MOo8JKbxeWhI/P3Mgl8d68giwXdezBM7Yqy0nD21kRSaEI/A
	 9mYdlAYklX5KnyN0w37Ch6WoPNyDS+NHAfyyk30xs3QtxbsQc33k2wUISUryqCfvqflhH
	 p1d8O3FR90DUhTGZS3MJflojuHsz2Yb0Jk5OK8C2rmREvHAp0HFfPe3DuI5u1DJtarg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fHGY+yaK;
	arc=none smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24BF4606A327
	for <linux-input@vger.kernel.org>; Sun, 29 Nov 2026 10:04:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24BF4606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fHGY+yaK
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c10dc41270so9857026e87.2
        for <linux-input@vger.kernel.org>; Sun, 29 Nov 2026 02:04:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795946660; x=1796551460; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=06+NPpqn5G8Ro/Gm5QXDgo5VblblhgCPMQPCIgaBL/k=;
        b=fHGY+yaKG/+k6ghkloRAEhGhzCYkD3TkUvKkGVP8aGzyHu49VnxrrcMsW69SO71veM
         lKK9yoJCppPYTU67kELy1M8NwuggP91h6hlNa7qhmdLMWUBihvtwPHhvJFW59nE7vhhs
         c5IW7szsVnDv4TAbfw81QlEm1zyiTyNfPW7daU3k3bNp+w4Fuvre2s/6FoGRzmCuCpmY
         41BUnUIN32O4RZtb7ioStoLZjcBSifDuJ2zlFUldh4jngHAWalC49JNHJBxrhaQ0UjEf
         fK8EiPF9BjzsIGBKtcFFU2KPtZq3mEEPG9gfjWRkOW8hhlCzkogBZ5IfJp4kmqen7HbH
         zTvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795946660; x=1796551460;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=06+NPpqn5G8Ro/Gm5QXDgo5VblblhgCPMQPCIgaBL/k=;
        b=zEBxzZ1UajGIywjxTltqkxvHRA3tjoE+uBb4JIEFo4kmiD5IkLdgbAp2EF9EeBNuEl
         fh6YKLZfDENrAOK3+AonDMZKDcrqUA9gJWawN+ZIWTVsf2qpOc/LqQi43AxVo/JlQefS
         fF26x03q1wh+Y9RJWasi6FJm4avp2d+32zDbPNmFFgNRY4aewDlz8FLnLc/HlkGVpvaI
         SrfRMdRwYfTIGJ3M+9LMCvGtySTJjBxlvZX1soJX1X3kq6GUcgssbzUL/U83Qawbec9r
         rt/iUknjG0M6zYM7MhCsTdqiB8mLrgenNN+Swi5QV9VU9iKYlPRbZwfCQLvWsMYzJt5N
         FWaQ==
X-Forwarded-Encrypted: i=1; AL+hErGpyyavnaqC+qL9bBNbTIW6lMG6DqJZt5R7mCol0i6JIIMRXvJns7pkdMwV33eyrZ6UMTaTDJYen7CF7A==@vger.kernel.org
X-Gm-Message-State: APuU4Z/92sg04uPSgb/G/N4lhb5Mqid9dwCFHGgf9UhoV9pD5S73ZOVH
	B1uyHEr8/aaWtYwVLqKgF32suzWyfVklpSI0/af0ehsabE3Hvd6O0Sn/
X-Gm-Gg: AZFdTZdBJUUIr15w4HwE+WlPYSwUEDkO7mCLT72Zl5YNI5xWF9p1OhUJclS3fyVGPE8
	0F2rF+r7o/qWwlHNFH0USR0t2ewjNkVe8beT0xFgAwcX0jU6LNK4T0hBq0z+BnTZPncbNg/knr8
	QyMf4HRevdPbkZruM+MYP+hcN73v06VotxK+0uYjIERjGQYgWIJ1fuTk87zCTYbHQW0ZEegXu5D
	47ZBumsB29zSxWD8SSWSlj9EG+FR4bLOZR6hErCIny+rscrHOxTQqcLa6v+bnhHSRvgn2xk3G6n
	sTspJdP/Lx0E+xTvgVkTYUvH0gIUHfbByBZaztvq0V1gFI5cl69kZ0uLbrze7T9CVVbC5KgSNM9
	r6vhQFfjTSec/esrwZRWy9PLzyMDeG6tVKjcRLngX0eW8k+EOOnoNoXscgXTv92EpMhQUPyTd/T
	tXuOcfpeFs42+7osGzyrDt0hgIIiFSs0IvYnOMJOCk8xfxIyhxrb7CRhK3qTTwk5t+kg+D0C9WD
	PVzxJXHBa1XuCdNDGQB5doVcK5FiDkY+Yc58+H4RkJRfdZdmnUII2r4jPtEr+jkpITLKBicv44E
	a75ohZhOIksw1C9WwCifbZMAfjqZaTuP7UX3vfPROPsjBbI/pZEzlfb6L1WCe3Xuqnh6kmi6R8x
	/qmp+W3znSiHppS9oRUTI+yq4W5iPrizjLafjgNyhC76g5B8=
X-Received: by 2002:a05:6512:1189:b0:5c0:465:3fb2 with SMTP id 2adb3069b0e04-5c1bc691013mr8058648e87.3.1795946660016;
        Sun, 29 Nov 2026 02:04:20 -0800 (PST)
Received: from ubuntu-mnaranjo-hetzner.taild673f0.ts.net (static.121.93.109.65.clients.your-server.de. [65.109.93.121])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd0419c2sm7186887e87.52.2026.11.29.02.04.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 02:04:19 -0800 (PST)
From: Manuel Naranjo <naranjo.manuel@gmail.com>
To: Johan Hovold <johan@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-usb@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	linux-mips@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	Manuel Naranjo <naranjo.manuel@gmail.com>
Subject: [PATCH 1/2] USB: serial: remove aircable driver
Date: Sun, 29 Nov 2026 11:03:52 +0100
Message-ID: <20261129100353.3055950-2-naranjo.manuel@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129100353.3055950-1-naranjo.manuel@gmail.com>
References: <20261129100353.3055950-1-naranjo.manuel@gmail.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Remove the aircable USB serial driver for AIRcable USB Bluetooth dongles.

The AIRcable USB hardware was last sold over 20 years ago and is no longer
available or testable. As the original author of the driver, remove it
along with its Kconfig, Makefile, and defconfig entries.

Signed-off-by: Manuel Naranjo <naranjo.manuel@gmail.com>
---
 arch/mips/configs/mtx1_defconfig      |   1 -
 arch/powerpc/configs/ppc6xx_defconfig |   1 -
 drivers/usb/serial/Kconfig            |   8 --
 drivers/usb/serial/Makefile           |   1 -
 drivers/usb/serial/aircable.c         | 160 --------------------------
 5 files changed, 171 deletions(-)
 delete mode 100644 drivers/usb/serial/aircable.c

diff --git a/arch/mips/configs/mtx1_defconfig b/arch/mips/configs/mtx1_defconfig
index 095176c3d..326b7a59b 100644
--- a/arch/mips/configs/mtx1_defconfig
+++ b/arch/mips/configs/mtx1_defconfig
@@ -465,7 +465,6 @@ CONFIG_USB_MDC800=m
 CONFIG_USB_MICROTEK=m
 CONFIG_USB_SERIAL=m
 CONFIG_USB_SERIAL_GENERIC=y
-CONFIG_USB_SERIAL_AIRCABLE=m
 CONFIG_USB_SERIAL_ARK3116=m
 CONFIG_USB_SERIAL_BELKIN=m
 CONFIG_USB_SERIAL_WHITEHEAT=m
diff --git a/arch/powerpc/configs/ppc6xx_defconfig b/arch/powerpc/configs/ppc6xx_defconfig
index 8aab229fb..e77696a42 100644
--- a/arch/powerpc/configs/ppc6xx_defconfig
+++ b/arch/powerpc/configs/ppc6xx_defconfig
@@ -819,7 +819,6 @@ CONFIG_USB_MICROTEK=m
 CONFIG_USB_USS720=m
 CONFIG_USB_SERIAL=m
 CONFIG_USB_SERIAL_GENERIC=y
-CONFIG_USB_SERIAL_AIRCABLE=m
 CONFIG_USB_SERIAL_ARK3116=m
 CONFIG_USB_SERIAL_BELKIN=m
 CONFIG_USB_SERIAL_CH341=m
diff --git a/drivers/usb/serial/Kconfig b/drivers/usb/serial/Kconfig
index ef8d1c73c..2d163003b 100644
--- a/drivers/usb/serial/Kconfig
+++ b/drivers/usb/serial/Kconfig
@@ -76,14 +76,6 @@ config USB_SERIAL_SIMPLE
 	  To compile this driver as a module, choose M here: the module
 	  will be called usb-serial-simple.
 
-config USB_SERIAL_AIRCABLE
-	tristate "USB AIRcable Bluetooth Dongle Driver"
-	help
-	    Say Y here if you want to use USB AIRcable Bluetooth Dongle.
-
-	    To compile this driver as a module, choose M here: the module
-	    will be called aircable.
-
 config USB_SERIAL_ARK3116
 	tristate "USB ARK Micro 3116 USB Serial Driver"
 	help
diff --git a/drivers/usb/serial/Makefile b/drivers/usb/serial/Makefile
index c7bb1a881..3936bead1 100644
--- a/drivers/usb/serial/Makefile
+++ b/drivers/usb/serial/Makefile
@@ -11,7 +11,6 @@ usbserial-y := usb-serial.o generic.o bus.o
 
 usbserial-$(CONFIG_USB_SERIAL_CONSOLE)	+= console.o
 
-obj-$(CONFIG_USB_SERIAL_AIRCABLE)		+= aircable.o
 obj-$(CONFIG_USB_SERIAL_ARK3116)		+= ark3116.o
 obj-$(CONFIG_USB_SERIAL_BELKIN)			+= belkin_sa.o
 obj-$(CONFIG_USB_SERIAL_CH341)			+= ch341.o
diff --git a/drivers/usb/serial/aircable.c b/drivers/usb/serial/aircable.c
deleted file mode 100644
index 2a76f1f0e..000000000
--- a/drivers/usb/serial/aircable.c
+++ /dev/null
@@ -1,160 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0
-/*
- * AIRcable USB Bluetooth Dongle Driver.
- *
- * Copyright (C) 2010 Johan Hovold <jhovold@gmail.com>
- * Copyright (C) 2006 Manuel Francisco Naranjo (naranjo.manuel@gmail.com)
- *
- * The device works as an standard CDC device, it has 2 interfaces, the first
- * one is for firmware access and the second is the serial one.
- * The protocol is very simply, there are two possibilities reading or writing.
- * When writing the first urb must have a Header that starts with 0x20 0x29 the
- * next two bytes must say how much data will be sent.
- * When reading the process is almost equal except that the header starts with
- * 0x00 0x20.
- *
- * The device simply need some stuff to understand data coming from the usb
- * buffer: The First and Second byte is used for a Header, the Third and Fourth
- * tells the  device the amount of information the package holds.
- * Packages are 60 bytes long Header Stuff.
- * When writing to the device the first two bytes of the header are 0x20 0x29
- * When reading the bytes are 0x00 0x20, or 0x00 0x10, there is an strange
- * situation, when too much data arrives to the device because it sends the data
- * but with out the header. I will use a simply hack to override this situation,
- * if there is data coming that does not contain any header, then that is data
- * that must go directly to the tty, as there is no documentation about if there
- * is any other control code, I will simply check for the first
- * one.
- *
- * I have taken some info from a Greg Kroah-Hartman article:
- * http://www.linuxjournal.com/article/6573
- * And from Linux Device Driver Kit CD, which is a great work, the authors taken
- * the work to recompile lots of information an knowledge in drivers development
- * and made it all available inside a cd.
- * URL: http://kernel.org/pub/linux/kernel/people/gregkh/ddk/
- *
- */
-
-#include <linux/unaligned.h>
-#include <linux/tty.h>
-#include <linux/slab.h>
-#include <linux/module.h>
-#include <linux/tty_flip.h>
-#include <linux/usb.h>
-#include <linux/usb/serial.h>
-
-/* Vendor and Product ID */
-#define AIRCABLE_VID		0x16CA
-#define AIRCABLE_USB_PID	0x1502
-
-/* Protocol Stuff */
-#define HCI_HEADER_LENGTH	0x4
-#define TX_HEADER_0		0x20
-#define TX_HEADER_1		0x29
-#define RX_HEADER_0		0x00
-#define RX_HEADER_1		0x20
-#define HCI_COMPLETE_FRAME	64
-
-/* rx_flags */
-#define THROTTLED		0x01
-#define ACTUALLY_THROTTLED	0x02
-
-#define DRIVER_AUTHOR "Naranjo, Manuel Francisco <naranjo.manuel@gmail.com>, Johan Hovold <jhovold@gmail.com>"
-#define DRIVER_DESC "AIRcable USB Driver"
-
-/* ID table that will be registered with USB core */
-static const struct usb_device_id id_table[] = {
-	{ USB_DEVICE(AIRCABLE_VID, AIRCABLE_USB_PID) },
-	{ },
-};
-MODULE_DEVICE_TABLE(usb, id_table);
-
-static int aircable_prepare_write_buffer(struct usb_serial_port *port,
-						void *dest, size_t size)
-{
-	int count;
-	unsigned char *buf = dest;
-
-	count = kfifo_out_locked(&port->write_fifo, buf + HCI_HEADER_LENGTH,
-					size - HCI_HEADER_LENGTH, &port->lock);
-	buf[0] = TX_HEADER_0;
-	buf[1] = TX_HEADER_1;
-	put_unaligned_le16(count, &buf[2]);
-
-	return count + HCI_HEADER_LENGTH;
-}
-
-static int aircable_calc_num_ports(struct usb_serial *serial,
-					struct usb_serial_endpoints *epds)
-{
-	/* Ignore the first interface, which has no bulk endpoints. */
-	if (epds->num_bulk_out == 0) {
-		dev_dbg(&serial->interface->dev,
-			"ignoring interface with no bulk-out endpoints\n");
-		return -ENODEV;
-	}
-
-	return 1;
-}
-
-static int aircable_process_packet(struct usb_serial_port *port,
-		int has_headers, char *packet, int len)
-{
-	if (has_headers) {
-		len -= HCI_HEADER_LENGTH;
-		packet += HCI_HEADER_LENGTH;
-	}
-	if (len <= 0) {
-		dev_dbg(&port->dev, "%s - malformed packet\n", __func__);
-		return 0;
-	}
-
-	tty_insert_flip_string(&port->port, packet, len);
-
-	return len;
-}
-
-static void aircable_process_read_urb(struct urb *urb)
-{
-	struct usb_serial_port *port = urb->context;
-	char *data = urb->transfer_buffer;
-	int has_headers;
-	int count;
-	int len;
-	int i;
-
-	has_headers = (urb->actual_length > 2 && data[0] == RX_HEADER_0);
-
-	count = 0;
-	for (i = 0; i < urb->actual_length; i += HCI_COMPLETE_FRAME) {
-		len = min_t(int, urb->actual_length - i, HCI_COMPLETE_FRAME);
-		count += aircable_process_packet(port, has_headers,
-								&data[i], len);
-	}
-
-	if (count)
-		tty_flip_buffer_push(&port->port);
-}
-
-static struct usb_serial_driver aircable_device = {
-	.driver = {
-		.name =		"aircable",
-	},
-	.id_table = 		id_table,
-	.bulk_out_size =	HCI_COMPLETE_FRAME,
-	.calc_num_ports =	aircable_calc_num_ports,
-	.process_read_urb =	aircable_process_read_urb,
-	.prepare_write_buffer =	aircable_prepare_write_buffer,
-	.throttle =		usb_serial_generic_throttle,
-	.unthrottle =		usb_serial_generic_unthrottle,
-};
-
-static struct usb_serial_driver * const serial_drivers[] = {
-	&aircable_device, NULL
-};
-
-module_usb_serial_driver(serial_drivers, id_table);
-
-MODULE_AUTHOR(DRIVER_AUTHOR);
-MODULE_DESCRIPTION(DRIVER_DESC);
-MODULE_LICENSE("GPL v2");
-- 
2.53.0

