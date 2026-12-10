Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796871427;
	b=Wxh7J/Sv09ciMrF4Ory++APIzR/Z+XDNZAmyMpPmv/FKI2TH0U9aD1DgWRBAk6HwXhC1
	 fHyl3ZmRf3wArZYIJqspgn/bSMJDyANB/P+FO2SiLmqfUNCVgo7EOVc3IStrPF4ryCAwr
	 s+NGEwU1o8fEN1Qgp7CmY8rhVNHa6QvEm2IJMqHMb9UjvhJbHP8lLdlbIZy55ys52mABX
	 587xTCEtxGLgIt4wqjZTMgB2gtUASNslAqdh2USo5UnIY+JvSxLjVypXpYqsB+a5ahjxi
	 uyKmJm1EyoGXWa4v9DEI9yjtwodLzs+MR78hF665UKqSQVRDx5+z7FY0oioDEdfUWig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796871427;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=po80OEkEor5f4bHIenlE/2M4Y9zBjuegeq/s0QX6WSQ=;
	b=JI3WiJ+glZVmMPf9Qr1fjVmTxsSr6qqyy00FSSwOrhAORly+u6GT+isMVotPL5HT2rXG
	 lq2qkQbZdCw9FhCJc19Xct9juvh+ACbL9KwWwT9HyX+/jFSh99BRDvDBVj1Ahb4AUQbGq
	 95NNPxtEj3TuMAXGPzQ+ex2vVro6aOxLBfpSu7tYm2NcEWxnz8+psdpxOXz+KfbltbC44
	 F6ap5kmF/hsCaQSQvU4bbHEdVHSsNUeSo4DVX495MqYa8J12K2tqoMBsAMOTO7+x3Rb+c
	 Ozx8WhEPxeoPZSU/O9XDKN3HvESej9HCIKx5YIEwetf1xMS5BPHjgXVF43CWyMv1H2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LfKeS6SJ;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39C5A606A329
	for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 02:57:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39C5A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LfKeS6SJ
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8bddb1172a4so308470b3a.1
        for <linux-input@vger.kernel.org>; Wed, 09 Dec 2026 18:57:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796871425; x=1797476225; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=po80OEkEor5f4bHIenlE/2M4Y9zBjuegeq/s0QX6WSQ=;
        b=LfKeS6SJ4QVpjLf2CXwY974zip5fxpZBSjLXAvEg4Va7y9aqmMuPMp6HnOz5BOhDEZ
         ZoTIS6cT7wLxabRSpSnmd74T7Cz2peYxMUjFn4/+URqXr1ZPQbi8EW7yCylQmaJ0QHtt
         K8u5SRKSGJg8m2XkMwERBFam51inEVUuoOYzfWSIgv2/f2mi0l1Zf2ZBHvQz+IwwIF6t
         Sbgpht54bhnzry3LmNirOB6U81T8Y4rDgFr/wudoZWnv5zx4MpBR2GHp4dX8So5W4bfu
         9riVWutK2L8fITRHuBEg/K23ozGpwKiyDsIsyhiTb1h9Rjxj/ILr9hc+D2YN/kom4ESF
         5tqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796871425; x=1797476225;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=po80OEkEor5f4bHIenlE/2M4Y9zBjuegeq/s0QX6WSQ=;
        b=D+/G9qhkYOHUufqdfTWLC+QBne8IlX/NoCLzKRUSfMOC9YKNn5oc4XSVQYfkp3mk26
         rZqjLkYwXcn941bCiiht2s/h43gd9MLnOS4M/JTw5qCK3HuNBoh0lmsiP2xSqiemvWB6
         WnongwDnk8H/9tZgyEjvAMd2hu1L943f5q2RJxMEaDn+WDzLj7i9frwmqKxvdvOuUCxi
         Rr5KKr/WUz7h+SLv5jrLCgtZKeZGgbppIXM7KXxITpz0nUZimkclTk8wYhWaq/AjPVq1
         BMeiEqypejI33wfGdynTGpIYR/Q1PAX5o2HVoTevRK1fU3Hr1qE8Ytw/ht17JCcSl4fc
         nXmw==
X-Gm-Message-State: AB4q+uFypNH0E/4NE+ZuTaN9Qbo+IFtLe6g0SYc2coel7vEgjxtFJ2+y
	yJ6UKPv34BDXG7FQqibsEkWh86oGEFCzzIqIwWRRuy+FIz4HF1O7Vymu35vzFq5jeKqjVQ==
X-Gm-Gg: AZFdTZfVJ6TmCin2cXMYhMaS1EtZ7r8tAodp5HmZLH+Qxq/tauaDB8HjN6KZY8AJ+Lc
	8eJUu+NpjkyDw1+polCCatcItWuqp18XEamHNqsZTXRxp8vhedYPwybFilZ7lsGBHUL7ZZd9Nmr
	c3IuLP761634h8W27X3SeV9MsvaLCOtfnhg3g0cuFL2M3sTTF2ev/BwXY2baklIUkFcU03jIKdD
	woG17/UsRneg4axgwJlDEv6G1CnRx7gSDkfTqwzDiPKz1i+kX2KSWMK2u4c7VmX8YTdweZ+IewW
	m1VeV2rTuQpSYNRJe4gaWecItjqB3Qd/7/dpnsfWBh2MLWIAdHl1CjLLpEalbCIeGVaMnz3rfKP
	m7nj7NiKbmp/qqgvFIjWPwdWh4Mll/SP2BVe0i3XEc3V5RqwQaHyycKI3dxn5kM2J2VS0dGjzwt
	SZEgRrTrj/HztEvPJ3lhvtzsLiRQKuf4hM/W/dz37QPVIHrWCsgKY3wQjkVzT3PTZuQRjaRYdXx
	26KnnEzH/HUoT6z7Le2yzPm/Ijg1vKO8ZLdSFElAHBUlvTabLEOY7/DHePz83+Y45tHO0g0DbDn
	a1QYmoMxv5VFSlA+JRexKAtaJsAN1RItfuu5L55zB5tZLy1rLR8qMw==
X-Received: by 2002:a17:90a:288:b0:3b8:a67f:d259 with SMTP id 98e67ed59e1d1-3b8a67fdef3mr85796a91.6.1796871425416;
        Wed, 09 Dec 2026 18:57:05 -0800 (PST)
Received: from localhost.localdomain ([240e:36d:b0b:7850::a60])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89f5f2c04sm610627a91.0.2026.12.09.18.57.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:57:05 -0800 (PST)
From: Jianfeng Liu <liujianfeng1994@gmail.com>
To: linux-input@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org
Cc: lujianhua000@gmail.com,
	Jianfeng Liu <liujianfeng1994@gmail.com>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Jiri Kosina <jikos@kernel.org>,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/4] HID: add support for the Xiaomi Elish detachable keyboard
Date: Thu, 10 Dec 2026 10:56:11 +0800
Message-ID: <20261210025628.3190701-4-liujianfeng1994@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210025628.3190701-1-liujianfeng1994@gmail.com>
References: <20261210025628.3190701-1-liujianfeng1994@gmail.com>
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

The internal USB MCU stays enumerated when the keyboard cover is
removed. Publishing its input interfaces unconditionally makes the
desktop treat the absent cover as a physical keyboard and suppress
the on-screen keyboard.

List 3206:3ffc in the HID special-driver table so this driver can
claim the physical interfaces before generic USB HID. After the MCU
reports the cover connected, create BUS_VIRTUAL children with the
same vendor and product IDs and let descriptor classification select
the native HID drivers. The children use the MCU's original report
format, so refuse a physical interface whose descriptor has been
replaced by HID-BPF.

Create the children after a valid connected reply. Remove them only
after two valid disconnected replies a debounce interval apart. A
failed query, including failure to resume the USB interface before
the request, clears a pending detach. Keep the vendor channels open
and poll every five seconds to recover missed notifications.

Runtime resume of this MCU has been observed to leave it reporting a
persistent TRX fault (A2 flags 0x01): the command channel still
answers, but keyboard reports stop until the device enumerates again.
Reject autosuspend with -EBUSY. System sleep is left to USB and HID.

Signed-off-by: Jianfeng Liu <liujianfeng1994@gmail.com>
---

 MAINTAINERS                    |   8 +
 drivers/hid/Kconfig            |  12 +
 drivers/hid/Makefile           |   1 +
 drivers/hid/hid-ids.h          |   3 +
 drivers/hid/hid-quirks.c       |   3 +
 drivers/hid/hid-xiaomi-elish.c | 564 +++++++++++++++++++++++++++++++++
 drivers/hid/hid-xiaomi-elish.h | 104 ++++++
 7 files changed, 695 insertions(+)
 create mode 100644 drivers/hid/hid-xiaomi-elish.c
 create mode 100644 drivers/hid/hid-xiaomi-elish.h

diff --git a/MAINTAINERS b/MAINTAINERS
index 0b3804f6b3a56..be07dea7b8db7 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -31186,6 +31186,14 @@ F:	fs/xfs/
 F:	include/uapi/linux/dqblk_xfs.h
 F:	include/uapi/linux/fsmap.h
 
+XIAOMI ELISH DETACHABLE KEYBOARD
+M:	Jianfeng Liu <liujianfeng1994@gmail.com>
+L:	linux-input@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/usb/xiaomi,elish-keyboard-mcu.yaml
+F:	drivers/hid/hid-xiaomi-elish.c
+F:	drivers/hid/hid-xiaomi-elish.h
+
 XIAOMI WMI KEYS DRIVER
 M:	Lucy Wong <lucywong2778@gmail.com>
 L:	platform-driver-x86@vger.kernel.org
diff --git a/drivers/hid/Kconfig b/drivers/hid/Kconfig
index 51d31368125cd..27b1a69d93ae0 100644
--- a/drivers/hid/Kconfig
+++ b/drivers/hid/Kconfig
@@ -559,6 +559,18 @@ config HID_XIAOMI
 	  Adds support for side buttons of Xiaomi Mi Dual Mode Wireless
 	  Mouse Silent Edition.
 
+config HID_XIAOMI_ELISH
+	tristate "Xiaomi Elish detachable keyboard"
+	depends on USB_HID
+	select HID_MULTITOUCH
+	help
+	  Register Elish keyboard input after validating an MCU connection reply.
+	  The internal USB MCU remains present with the cover detached.
+	  MCU notifications trigger connection queries. Confirmed cover removal
+	  unregisters input devices; periodic queries recover missed events.
+
+	  The module is called hid-xiaomi-elish.
+
 config HID_GYRATION
 	tristate "Gyration remote control"
 	help
diff --git a/drivers/hid/Makefile b/drivers/hid/Makefile
index 2257eb2ee2e4f..b2352c0032a38 100644
--- a/drivers/hid/Makefile
+++ b/drivers/hid/Makefile
@@ -156,6 +156,7 @@ obj-$(CONFIG_HID_UDRAW_PS3)	+= hid-udraw-ps3.o
 obj-$(CONFIG_HID_UNIVERSAL_PIDFF)	+= hid-universal-pidff.o
 obj-$(CONFIG_HID_LED)		+= hid-led.o
 obj-$(CONFIG_HID_XIAOMI)	+= hid-xiaomi.o
+obj-$(CONFIG_HID_XIAOMI_ELISH)	+= hid-xiaomi-elish.o
 obj-$(CONFIG_HID_XINMO)		+= hid-xinmo.o
 obj-$(CONFIG_HID_ZEROPLUS)	+= hid-zpff.o
 obj-$(CONFIG_HID_ZYDACRON)	+= hid-zydacron.o
diff --git a/drivers/hid/hid-ids.h b/drivers/hid/hid-ids.h
index b3b14d85f0f29..1df18bcf0c618 100644
--- a/drivers/hid/hid-ids.h
+++ b/drivers/hid/hid-ids.h
@@ -1664,6 +1664,9 @@
 #define USB_VENDOR_ID_XIAOMI		0x2717
 #define USB_DEVICE_ID_MI_SILENT_MOUSE	0x5014
 
+#define USB_VENDOR_ID_XIAOMI_PAD		0x3206
+#define USB_DEVICE_ID_XIAOMI_ELISH_KEYBOARD	0x3ffc
+
 #define USB_VENDOR_ID_XIN_MO			0x16c0
 #define USB_DEVICE_ID_XIN_MO_DUAL_ARCADE	0x05e1
 #define USB_DEVICE_ID_THT_2P_ARCADE		0x75e1
diff --git a/drivers/hid/hid-quirks.c b/drivers/hid/hid-quirks.c
index 2e04f89cc6476..2b9f5c560dff3 100644
--- a/drivers/hid/hid-quirks.c
+++ b/drivers/hid/hid-quirks.c
@@ -816,6 +816,9 @@ static const struct hid_device_id hid_have_special_driver[] = {
 #if IS_ENABLED(CONFIG_HID_UDRAW_PS3)
 	{ HID_USB_DEVICE(USB_VENDOR_ID_THQ, USB_DEVICE_ID_THQ_PS3_UDRAW) },
 #endif
+#if IS_ENABLED(CONFIG_HID_XIAOMI_ELISH)
+	{ HID_USB_DEVICE(USB_VENDOR_ID_XIAOMI_PAD, USB_DEVICE_ID_XIAOMI_ELISH_KEYBOARD) },
+#endif
 #if IS_ENABLED(CONFIG_HID_XINMO)
 	{ HID_USB_DEVICE(USB_VENDOR_ID_XIN_MO, USB_DEVICE_ID_XIN_MO_DUAL_ARCADE) },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_XIN_MO, USB_DEVICE_ID_THT_2P_ARCADE) },
diff --git a/drivers/hid/hid-xiaomi-elish.c b/drivers/hid/hid-xiaomi-elish.c
new file mode 100644
index 0000000000000..428ddbf8bfa22
--- /dev/null
+++ b/drivers/hid/hid-xiaomi-elish.c
@@ -0,0 +1,564 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * The internal USB MCU stays enumerated with the Elish cover detached.
+ * A permanently registered keyboard suppresses desktop on-screen keyboards
+ * even when the tablet has no cover attached.
+ */
+
+#include <linux/completion.h>
+#include <linux/hid.h>
+#include <linux/jiffies.h>
+#include <linux/list.h>
+#include <linux/module.h>
+#include <linux/mutex.h>
+#include <linux/rcupdate.h>
+#include <linux/slab.h>
+#include <linux/spinlock.h>
+#include <linux/usb.h>
+#include <linux/workqueue.h>
+
+#include "hid-ids.h"
+#include "hid-xiaomi-elish.h"
+
+#define ELISH_INTERFACES	4
+#define ELISH_COMMAND_IF	2
+#define ELISH_NOTIFY_IF	3
+#define ELISH_DEBOUNCE_MS	100
+#define ELISH_REPLY_TIMEOUT_MS	1000
+#define ELISH_POLL_INTERVAL_MS	5000U
+
+struct elish_interface;
+
+struct elish_device {
+	struct list_head node;
+	struct usb_device *usb;
+	unsigned int users;
+	struct mutex lock; /* Serializes interface lifetime and connection work. */
+	struct elish_interface *interfaces[ELISH_INTERFACES];
+	struct delayed_work query_work;
+	struct completion reply;
+	spinlock_t reply_lock; /* Protects replies and notification generation. */
+	bool pending;
+	struct elish_gate gate;
+	unsigned int generation;
+	unsigned int seen_generation;
+	int last_state;
+	int notified_state;
+	int state;
+	u8 flags;
+	u8 *command;
+};
+
+struct elish_interface {
+	struct elish_device *elish;
+	struct hid_device *hdev;
+	struct hid_device __rcu *child;
+	unsigned int number;
+};
+
+static LIST_HEAD(elish_devices);
+static DEFINE_MUTEX(elish_devices_lock);
+
+static int elish_child_parse(struct hid_device *child)
+{
+	struct hid_device *physical = child->driver_data;
+
+	return hid_parse_report(child, physical->dev_rdesc, physical->dev_rsize);
+}
+
+static int elish_child_start(struct hid_device *child)
+{
+	return 0;
+}
+
+static void elish_child_stop(struct hid_device *child)
+{
+}
+
+static int elish_child_open(struct hid_device *child)
+{
+	return hid_hw_open(child->driver_data);
+}
+
+static void elish_child_close(struct hid_device *child)
+{
+	hid_hw_close(child->driver_data);
+}
+
+static int elish_child_raw_request(struct hid_device *child,
+				   unsigned char reportnum, u8 *buf, size_t size,
+				   unsigned char type, int request)
+{
+	struct hid_device *physical = child->driver_data;
+	struct usb_interface *intf = to_usb_interface(physical->dev.parent);
+	int ret;
+
+	ret = usb_autopm_get_interface(intf);
+	if (ret)
+		return ret;
+	ret = hid_hw_raw_request(physical, reportnum, buf, size, type, request);
+	usb_autopm_put_interface(intf);
+	return ret;
+}
+
+static int elish_child_output_report(struct hid_device *child, u8 *buf,
+				     size_t size)
+{
+	struct hid_device *physical = child->driver_data;
+	struct usb_interface *intf = to_usb_interface(physical->dev.parent);
+	int ret;
+
+	ret = usb_autopm_get_interface(intf);
+	if (ret)
+		return ret;
+	ret = hid_hw_output_report(physical, buf, size);
+	usb_autopm_put_interface(intf);
+	return ret;
+}
+
+static int elish_child_power(struct hid_device *child, int level)
+{
+	return hid_hw_power(child->driver_data, level);
+}
+
+static const struct hid_ll_driver elish_child_ll_driver = {
+	.parse = elish_child_parse,
+	.start = elish_child_start,
+	.stop = elish_child_stop,
+	.open = elish_child_open,
+	.close = elish_child_close,
+	.power = elish_child_power,
+	.raw_request = elish_child_raw_request,
+	.output_report = elish_child_output_report,
+};
+
+/* Caller holds the device lock. Native HID drivers own the children's input. */
+static int elish_create_child(struct elish_interface *iface)
+{
+	struct hid_device *physical = iface->hdev;
+	struct hid_device *child;
+	int ret;
+
+	if (rcu_access_pointer(iface->child))
+		return 0;
+	child = hid_allocate_device();
+	if (IS_ERR(child))
+		return PTR_ERR(child);
+
+	child->ll_driver = &elish_child_ll_driver;
+	child->driver_data = physical;
+	child->dev.parent = physical->dev.parent;
+	/* Keep synthetic children outside the USB special-driver match. */
+	child->bus = BUS_VIRTUAL;
+	child->vendor = physical->vendor;
+	child->product = physical->product;
+	child->version = physical->version;
+	child->type = physical->type;
+	child->country = physical->country;
+	strscpy(child->name, physical->name, sizeof(child->name));
+	strscpy(child->phys, physical->phys, sizeof(child->phys));
+	strscpy(child->uniq, physical->uniq, sizeof(child->uniq));
+	ret = hid_add_device(child);
+	if (ret) {
+		hid_destroy_device(child);
+		return ret;
+	}
+	rcu_assign_pointer(iface->child, child);
+	hid_info(physical, "MCU verified: published native HID child for interface %u\n",
+		 iface->number);
+	return 0;
+}
+
+static void elish_destroy_child(struct elish_interface *iface)
+{
+	struct hid_device *child;
+
+	child = rcu_dereference_protected(iface->child, lockdep_is_held(&iface->elish->lock));
+	if (!child)
+		return;
+	RCU_INIT_POINTER(iface->child, NULL);
+	synchronize_rcu();
+	hid_destroy_device(child);
+}
+
+static void elish_invalidate_state(struct elish_device *elish)
+{
+	unsigned long flags;
+
+	lockdep_assert_held(&elish->lock);
+	spin_lock_irqsave(&elish->reply_lock, flags);
+	elish->pending = false;
+	elish->notified_state = -EAGAIN;
+	elish->generation++;
+	spin_unlock_irqrestore(&elish->reply_lock, flags);
+	elish->gate.detach_pending = false;
+	elish->last_state = -EAGAIN;
+}
+
+/*
+ * No transaction ID has been identified in A2 replies. A delayed reply can
+ * satisfy a later query. Vendor hidraw supports passive observation, but
+ * concurrent userspace queries share this reply stream and can race the worker.
+ */
+static int elish_query(struct elish_device *elish, struct hid_device *hdev)
+{
+	unsigned long flags;
+	int ret;
+
+	reinit_completion(&elish->reply);
+	spin_lock_irqsave(&elish->reply_lock, flags);
+	elish->state = -ETIMEDOUT;
+	elish->pending = true;
+	spin_unlock_irqrestore(&elish->reply_lock, flags);
+
+	/* Keep the DMA buffer separate from fields changed by receive callbacks. */
+	ret = hid_hw_output_report(hdev, elish->command, ELISH_QUERY_SIZE);
+	if (ret == ELISH_QUERY_SIZE) {
+		wait_for_completion_timeout(&elish->reply,
+					    msecs_to_jiffies(ELISH_REPLY_TIMEOUT_MS));
+		spin_lock_irqsave(&elish->reply_lock, flags);
+		ret = elish->state;
+		spin_unlock_irqrestore(&elish->reply_lock, flags);
+	} else if (ret >= 0) {
+		ret = -EIO;
+	}
+	spin_lock_irqsave(&elish->reply_lock, flags);
+	elish->pending = false;
+	spin_unlock_irqrestore(&elish->reply_lock, flags);
+	return ret;
+}
+
+static void elish_query_work(struct work_struct *work)
+{
+	struct elish_device *elish = container_of(to_delayed_work(work),
+						struct elish_device, query_work);
+	struct elish_interface *command;
+	struct usb_interface *intf;
+	unsigned long flags, delay;
+	unsigned int generation;
+	unsigned int i;
+	bool changed;
+	int ret, state;
+
+	delay = msecs_to_jiffies(ELISH_POLL_INTERVAL_MS);
+	mutex_lock(&elish->lock);
+	command = elish->interfaces[ELISH_COMMAND_IF];
+	if (!command)
+		goto out;
+	intf = to_usb_interface(command->hdev->dev.parent);
+	ret = usb_autopm_get_interface(intf);
+	if (ret) {
+		/* A failed query attempt breaks detach confirmation. */
+		elish->gate.detach_pending = false;
+		goto again;
+	}
+
+	spin_lock_irqsave(&elish->reply_lock, flags);
+	generation = elish->generation;
+	spin_unlock_irqrestore(&elish->reply_lock, flags);
+	if (generation != elish->seen_generation)
+		elish->gate.detach_pending = false;
+	elish->seen_generation = generation;
+	hid_dbg(command->hdev, "requesting MCU connection state\n");
+	state = elish_query(elish, command->hdev);
+	spin_lock_irqsave(&elish->reply_lock, flags);
+	changed = generation != elish->generation;
+	spin_unlock_irqrestore(&elish->reply_lock, flags);
+	if (changed) {
+		/* A cover event raced the query; do not apply that stale result. */
+		elish->gate.detach_pending = false;
+		delay = msecs_to_jiffies(ELISH_DEBOUNCE_MS);
+		goto put_interface;
+	}
+	changed = elish_gate_update(&elish->gate, state, jiffies,
+				    msecs_to_jiffies(ELISH_DEBOUNCE_MS));
+	if (state < 0) {
+		if (state != elish->last_state)
+			hid_warn(command->hdev, "MCU state unknown (%d); keeping input %s\n",
+				 state, elish->gate.attached ? "enabled" : "withheld");
+		goto remember;
+	}
+	if (!state) {
+		if (changed) {
+			for (i = 0; i < ELISH_INPUT_INTERFACES; i++)
+				if (elish->interfaces[i])
+					elish_destroy_child(elish->interfaces[i]);
+			hid_info(command->hdev, "confirmed MCU detach: input removed\n");
+		} else if (!elish->gate.attached && elish->last_state != 0) {
+			hid_info(command->hdev, "validated MCU disconnected: input withheld\n");
+		}
+		if (elish->gate.detach_pending)
+			delay = msecs_to_jiffies(ELISH_DEBOUNCE_MS);
+		goto remember;
+	}
+	if (changed)
+		hid_info(command->hdev,
+			 "validated MCU A2 reply: flags=0x%02x connected; enabling input\n",
+			 elish->flags);
+	for (i = 0; i < ELISH_INPUT_INTERFACES; i++) {
+		if (!elish->interfaces[i])
+			continue;
+		ret = elish_create_child(elish->interfaces[i]);
+		if (ret)
+			hid_err(command->hdev, "interface %u child creation failed: %d\n",
+				i, ret);
+	}
+remember:
+	elish->last_state = state;
+put_interface:
+	usb_autopm_put_interface(intf);
+again:
+	/* A notification already queued at a shorter delay takes precedence. */
+	queue_delayed_work(system_freezable_wq, &elish->query_work, delay);
+out:
+	mutex_unlock(&elish->lock);
+}
+
+static struct elish_device *elish_get(struct usb_device *usb)
+{
+	static const u8 query[ELISH_QUERY_SIZE] = {
+		ELISH_QUERY_ID, 0x31, 0x80, 0x38, ELISH_QUERY_OPCODE, 0x01, 0x01, 0xda,
+	};
+	struct elish_device *elish;
+
+	mutex_lock(&elish_devices_lock);
+	list_for_each_entry(elish, &elish_devices, node) {
+		if (elish->usb == usb) {
+			elish->users++;
+			goto out;
+		}
+	}
+	elish = kzalloc_obj(*elish);
+	if (!elish)
+		goto out;
+	elish->command = kmemdup(query, sizeof(query), GFP_KERNEL);
+	if (!elish->command) {
+		kfree(elish);
+		elish = NULL;
+		goto out;
+	}
+	elish->usb = usb_get_dev(usb);
+	elish->users = 1;
+	elish->last_state = -EAGAIN;
+	elish->notified_state = -EAGAIN;
+	mutex_init(&elish->lock);
+	spin_lock_init(&elish->reply_lock);
+	init_completion(&elish->reply);
+	INIT_DELAYED_WORK(&elish->query_work, elish_query_work);
+	list_add(&elish->node, &elish_devices);
+out:
+	mutex_unlock(&elish_devices_lock);
+	return elish;
+}
+
+static void elish_put(struct elish_device *elish)
+{
+	bool release;
+
+	mutex_lock(&elish_devices_lock);
+	release = !--elish->users;
+	if (release)
+		list_del(&elish->node);
+	mutex_unlock(&elish_devices_lock);
+	if (release) {
+		cancel_delayed_work_sync(&elish->query_work);
+		usb_put_dev(elish->usb);
+		kfree(elish->command);
+		kfree(elish);
+	}
+}
+
+static int elish_raw_event(struct hid_device *hdev, struct hid_report *report,
+			   u8 *data, int size)
+{
+	struct elish_interface *iface = hid_get_drvdata(hdev);
+	struct elish_device *elish = iface->elish;
+	struct hid_device *child;
+	unsigned long flags;
+	bool accepted;
+	int state;
+
+	if (iface->number < ELISH_INPUT_INTERFACES) {
+		rcu_read_lock();
+		child = rcu_dereference(iface->child);
+		if (child)
+			hid_input_report(child, report->type, data, size, 1);
+		rcu_read_unlock();
+		return 1;
+	}
+	if (report->type != HID_INPUT_REPORT)
+		return 0;
+	if (iface->number == ELISH_NOTIFY_IF) {
+		state = elish_notification_state(data, size);
+		if (state == -EPROTO || state == -EBADMSG)
+			return 0;
+		spin_lock_irqsave(&elish->reply_lock, flags);
+		/* Ignore repeated status echoes, including any caused by a query. */
+		if (elish->notified_state == state) {
+			spin_unlock_irqrestore(&elish->reply_lock, flags);
+			return 0;
+		}
+		elish->notified_state = state;
+		elish->generation++;
+		spin_unlock_irqrestore(&elish->reply_lock, flags);
+		hid_dbg(hdev, "validated MCU notification: flags=0x%02x; scheduling query\n",
+			data[ELISH_FLAGS_OFFSET]);
+		mod_delayed_work(system_freezable_wq, &elish->query_work,
+				 msecs_to_jiffies(ELISH_DEBOUNCE_MS));
+		return 0;
+	}
+	if (iface->number != ELISH_COMMAND_IF)
+		return 0;
+	state = elish_connection_state(data, size);
+	if (state == -EPROTO || state == -EBADMSG)
+		return 0;
+	spin_lock_irqsave(&elish->reply_lock, flags);
+	accepted = elish->pending;
+	if (elish->pending) {
+		elish->state = state;
+		elish->flags = data[ELISH_FLAGS_OFFSET];
+		elish->pending = false;
+		complete(&elish->reply);
+	}
+	spin_unlock_irqrestore(&elish->reply_lock, flags);
+	if (accepted && state == -EIO)
+		hid_warn_ratelimited(hdev, "MCU fault reply: flags=0x%02x protection=0x%02x\n",
+				     data[ELISH_FLAGS_OFFSET], data[ELISH_PROTECTION_OFFSET]);
+	hid_dbg(hdev, "MCU reply: state=%d flags=0x%02x accepted=%d\n",
+		state, data[ELISH_FLAGS_OFFSET], accepted);
+	return 0;
+}
+
+static int elish_probe(struct hid_device *hdev, const struct hid_device_id *id)
+{
+	static const unsigned int descriptor_sizes[] = { 117, 260, 76, 25 };
+	struct usb_interface *intf;
+	struct elish_interface *iface;
+	struct elish_device *elish;
+	unsigned int number;
+	int ret;
+
+	if (!hid_is_usb(hdev))
+		return -ENODEV;
+	intf = to_usb_interface(hdev->dev.parent);
+	number = intf->cur_altsetting->desc.bInterfaceNumber;
+
+	if (number >= ELISH_INTERFACES ||
+	    hdev->dev_rsize != descriptor_sizes[number]) {
+		hid_err(hdev, "unsupported interface %u descriptor size %u; input withheld\n",
+			number, hdev->dev_rsize);
+		return -ENODEV;
+	}
+	/*
+	 * The virtual children use the original wire format. HID core keeps
+	 * both descriptor buffers stable while the driver probes.
+	 */
+	if (!hdev->bpf_rdesc || READ_ONCE(hdev->bpf_rsize) != hdev->dev_rsize ||
+	    memcmp(hdev->bpf_rdesc, hdev->dev_rdesc, hdev->dev_rsize)) {
+		hid_err(hdev, "physical descriptor fixup unsupported; input withheld\n");
+		return -ENODEV;
+	}
+	iface = kzalloc_obj(*iface);
+	if (!iface)
+		return -ENOMEM;
+	elish = elish_get(interface_to_usbdev(intf));
+	if (!elish) {
+		kfree(iface);
+		return -ENOMEM;
+	}
+	iface->elish = elish;
+	iface->hdev = hdev;
+	iface->number = number;
+	hid_set_drvdata(hdev, iface);
+	ret = hid_parse(hdev);
+	if (ret)
+		goto err_put;
+	if (number < ELISH_INPUT_INTERFACES)
+		hid_info(hdev, "interface %u: input withheld pending MCU connection\n",
+			 number);
+	ret = hid_hw_start(hdev, HID_CONNECT_DRIVER |
+			   (number >= ELISH_INPUT_INTERFACES ? HID_CONNECT_HIDRAW : 0));
+	if (ret)
+		goto err_put;
+	if (number >= ELISH_COMMAND_IF) {
+		ret = hid_hw_open(hdev);
+		if (ret)
+			goto err_stop;
+	}
+	mutex_lock(&elish->lock);
+	elish->interfaces[number] = iface;
+	if (number == ELISH_COMMAND_IF) {
+		memset(&elish->gate, 0, sizeof(elish->gate));
+		elish_invalidate_state(elish);
+		mod_delayed_work(system_freezable_wq, &elish->query_work, 0);
+		hid_info(hdev, "MCU hotplug monitor active; recovery poll=%u ms\n",
+			 ELISH_POLL_INTERVAL_MS);
+	} else if (elish->gate.attached) {
+		/* The input interfaces may probe after the MCU query completed. */
+		mod_delayed_work(system_freezable_wq, &elish->query_work, 0);
+	}
+	mutex_unlock(&elish->lock);
+	return 0;
+
+err_stop:
+	hid_hw_stop(hdev);
+err_put:
+	hid_set_drvdata(hdev, NULL);
+	elish_put(elish);
+	kfree(iface);
+	return ret;
+}
+
+static void elish_remove(struct hid_device *hdev)
+{
+	struct elish_interface *iface = hid_get_drvdata(hdev);
+	struct elish_device *elish = iface->elish;
+	unsigned int i;
+
+	mutex_lock(&elish->lock);
+	if (iface->number == ELISH_COMMAND_IF) {
+		elish_invalidate_state(elish);
+		memset(&elish->gate, 0, sizeof(elish->gate));
+		for (i = 0; i < ELISH_INPUT_INTERFACES; i++)
+			if (elish->interfaces[i])
+				elish_destroy_child(elish->interfaces[i]);
+	} else if (iface->number < ELISH_INPUT_INTERFACES) {
+		elish_destroy_child(iface);
+	}
+	elish->interfaces[iface->number] = NULL;
+	if (elish->interfaces[ELISH_COMMAND_IF])
+		mod_delayed_work(system_freezable_wq, &elish->query_work, 0);
+	mutex_unlock(&elish->lock);
+	if (iface->number == ELISH_COMMAND_IF)
+		cancel_delayed_work_sync(&elish->query_work);
+	if (iface->number >= ELISH_COMMAND_IF)
+		hid_hw_close(hdev);
+	hid_hw_stop(hdev);
+	elish_put(elish);
+	kfree(iface);
+}
+
+static const struct hid_device_id elish_devices_table[] = {
+	{ HID_USB_DEVICE(USB_VENDOR_ID_XIAOMI_PAD, USB_DEVICE_ID_XIAOMI_ELISH_KEYBOARD) },
+	{ }
+};
+MODULE_DEVICE_TABLE(hid, elish_devices_table);
+
+static int elish_suspend(struct hid_device *hdev, pm_message_t message)
+{
+	/* USB runtime resume can leave the MCU in a persistent TRX fault. */
+	return PMSG_IS_AUTO(message) ? -EBUSY : 0;
+}
+
+static struct hid_driver elish_driver = {
+	.name = "xiaomi-elish",
+	.id_table = elish_devices_table,
+	.probe = elish_probe,
+	.remove = elish_remove,
+	.raw_event = elish_raw_event,
+	.suspend = pm_ptr(elish_suspend),
+};
+module_hid_driver(elish_driver);
+
+MODULE_DESCRIPTION("Xiaomi Elish MCU connection-gated keyboard");
+MODULE_LICENSE("GPL");
diff --git a/drivers/hid/hid-xiaomi-elish.h b/drivers/hid/hid-xiaomi-elish.h
new file mode 100644
index 0000000000000..8353c46f2d513
--- /dev/null
+++ b/drivers/hid/hid-xiaomi-elish.h
@@ -0,0 +1,104 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef HID_XIAOMI_ELISH_H
+#define HID_XIAOMI_ELISH_H
+
+#include <linux/bits.h>
+#include <linux/errno.h>
+#include <linux/jiffies.h>
+#include <linux/types.h>
+
+#define ELISH_QUERY_SIZE		32
+#define ELISH_QUERY_ID		0x4e
+#define ELISH_QUERY_OPCODE		0xa1
+#define ELISH_INPUT_INTERFACES		2
+#define ELISH_REPORT_SIZE		64
+#define ELISH_REPLY_ID		0x24
+#define ELISH_NOTIFY_ID		0x26
+#define ELISH_STATUS_OPCODE		0xa2
+#define ELISH_PAYLOAD_OFFSET		5
+#define ELISH_PAYLOAD_SIZE		13
+#define ELISH_FLAGS_OFFSET		9
+#define ELISH_PROTECTION_OFFSET	18
+#define ELISH_CHECKSUM_OFFSET		19
+#define ELISH_LINK_MASK		0x03
+#define ELISH_STATE_MASK		0x63
+#define ELISH_CONNECTED		0x23
+#define ELISH_TRX_FAULT		0x01
+#define ELISH_POGO_FAULT		0x43
+
+/*
+ * A2 framing was inferred from USB captures of cover attach, detach and
+ * reattach. Byte 17 varies even within the same connection state. Its
+ * meaning and that of the other unused fields remain unknown.
+ */
+static inline int elish_report_state(const u8 *data, size_t size, u8 report_id)
+{
+	u8 checksum = 0;
+	u8 flags;
+	unsigned int i;
+
+	if (size != ELISH_REPORT_SIZE || data[0] != report_id ||
+	    data[1] != 0x31 || data[2] != 0x38 || data[3] != 0x80 ||
+	    data[4] != ELISH_STATUS_OPCODE ||
+	    data[ELISH_PAYLOAD_OFFSET] != ELISH_PAYLOAD_SIZE)
+		return -EPROTO;
+
+	for (i = 0; i < ELISH_CHECKSUM_OFFSET; i++)
+		checksum += data[i];
+	if (checksum != data[ELISH_CHECKSUM_OFFSET])
+		return -EBADMSG;
+
+	/* Protection, TRX and pogo faults must not authorize input devices. */
+	flags = data[ELISH_FLAGS_OFFSET];
+	if (data[ELISH_PROTECTION_OFFSET] ||
+	    (flags & ELISH_LINK_MASK) == ELISH_TRX_FAULT ||
+	    (flags & ELISH_STATE_MASK) == ELISH_POGO_FAULT)
+		return -EIO;
+	if ((flags & ELISH_STATE_MASK) == ELISH_CONNECTED)
+		return 1;
+	if (!(flags & ELISH_LINK_MASK))
+		return 0;
+
+	return -EAGAIN;
+}
+
+static inline int elish_connection_state(const u8 *data, size_t size)
+{
+	return elish_report_state(data, size, ELISH_REPLY_ID);
+}
+
+static inline int elish_notification_state(const u8 *data, size_t size)
+{
+	return elish_report_state(data, size, ELISH_NOTIFY_ID);
+}
+
+struct elish_gate {
+	bool attached;
+	bool detach_pending;
+	unsigned long detach_since;
+};
+
+/* Require two valid disconnected queries separated by the debounce interval. */
+static inline bool elish_gate_update(struct elish_gate *gate, int state,
+				     unsigned long now, unsigned long debounce)
+{
+	bool before = gate->attached;
+
+	if (state != 0) {
+		gate->detach_pending = false;
+		if (state == 1)
+			gate->attached = true;
+	} else if (gate->attached) {
+		if (!gate->detach_pending) {
+			gate->detach_pending = true;
+			gate->detach_since = now;
+		} else if (time_after_eq(now, gate->detach_since + debounce)) {
+			gate->attached = false;
+			gate->detach_pending = false;
+		}
+	}
+
+	return gate->attached != before;
+}
+
+#endif
-- 
2.47.3

