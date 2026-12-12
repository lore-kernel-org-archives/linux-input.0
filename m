Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797112977;
	b=Tj9DEQk8XGpFBslMWs6xL4JbWUOH//2MtyoKcxg5s7QygRD4y4qI59WVoz0qFpJAobcm
	 VnfDVhEYaCECFv2ehVXsX6ZVJ87u9wQf9uoZuhnZpC/7c7dII5D6Ew72uEiCR2Jt4SYBz
	 mLANWxT41fvC87cALFk2B0L9nLr/yzPRXakzt+9SRGRCUFelk3zPlVwbKkyzjh7kWR5FL
	 wYCfgyK6kQ5LWExBnFNELYuygCvXUcCKw6QytnYuqhW4XeMtWUExBb3uJIw3eujTuA31M
	 Z93EP9vF0mkfFSMKkpP1ICtKKOVPhlYB1gpwYqZ+WzqZr2srKjJzVMJA3S/HXLgXlLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797112977;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wlqRqqiFHhT4FZuPC2BHCVTmMHrN7SHOvxG3zcJAaz0=;
	b=yDCo/GoJiIiVmEceBEvJSu4WBSv7Mn2bGGWwngabtnV02SWThJr8xM2jwuPY7vk57XR0
	 M95pnxf09PggFg3y0CpzLyxHcUfEVXN6+FUd7bK4oroP+d+o5nf2Odx6cPtnKOoKu1lJx
	 6hcX8SahWnYWsiEq1E0vwtQfwOB2vA5OsldYFlPcrA7PvMHXJji7lySttE8JC7tAeWEOY
	 6b5+rx5qtkq2zN32iLmYL4Dcj2vFAI4O2R6EJxZSjBRmT1jZ+29UdU4oQWYd+o/WnI63R
	 OvnYmK9JAJhSBEUzzm80oylric5X425ghX/0+1nQkfr0ix55/rnFc+XrisjF+2QIX1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bT9So94T;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 707EF606A688
	for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 22:02:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 707EF606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bT9So94T
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4a32576da88so1206991f8f.3
        for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 14:02:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797112975; x=1797717775; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wlqRqqiFHhT4FZuPC2BHCVTmMHrN7SHOvxG3zcJAaz0=;
        b=bT9So94TAuXAT013ueoiYMHahcJTnUTJ/0Zcza99BB+hNyBYgNfMwz9ZuzNozbXkQv
         vpwtT0GUOgAWqIPbk5W+8n2ceW6GzkF9s6X6nowC1S0ZHXx3/+uUVsrnXCfTSLo5IRgf
         PHVd3fSycTKv3nmzajHN+pZAHcgj7s9Gb5VK9uqkNfsYT+TSKD0Bg6V41Pfd0cHgMyYo
         CMgBuUViHMBXmCiA6mRcPQt0PVDPuO4SZ2MN2gCQ8CuOipb9El73D/QjGxLEjf9+tubs
         WtPi9V3M5k+6sKQxEHqmFLr2Uf01/5II8VpiEiEXkueh6XchmxtfRm9znYonUV+RHmF/
         ErLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797112975; x=1797717775;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wlqRqqiFHhT4FZuPC2BHCVTmMHrN7SHOvxG3zcJAaz0=;
        b=TMAFy++Km/0dZCBXlYPF5IHoAohxkAKS73dPk63D92bmMZbGYf4x13RCZrMD79/wUb
         oknWdulh7d3aF05RsjI70zrmTZ0Sih6aNm877Hes94yyL4q0hmX20LVpme0TUP7MV1P1
         Ke9G1TVt+vY42lfF412ghkBWaUrIzJd7r57VKY9jT18ajbsS0vMGrEDI7ejcNtBflU24
         BuHKBK2F2MMNBsJQiatcpnq04uXGlJuDyrRmrijOfbAsdhlxvmVTK2yGO8jqlX+Ez8gd
         ciwS9kbksL1v5hv9pYkFplLU+tDtpufv3VcL//3btVCgOJGWvCml/hBAkZ0LIjcrC7lb
         BoTA==
X-Forwarded-Encrypted: i=1; AL+hErFY88aLiN8b8nPKauXjfzfacozrAyQv/alvm+/IK1D26r8aQIfpffWvXgw6NjAGSk3ns3ZfFe51uaPAGA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEBk8U8++MXiZNZs9gI2beWhfnRKT0TCEROWqELCiqHs8+hT2Ex
	L1QoyJyoD1RRzrj2j7sUu/QfygqXzRGPhwt/Pkd3FpStnJJ9mov5x+jQ
X-Gm-Gg: AZFdTZet9PFYQ5dSoE993vb+pBLjB2lgPOO9kjBOD1JefKgbaf7T0FI7bxvk1Ya4Rpd
	QKl1Wec8mgBt7MhpBDZoK7CThrcWUv0Cif6sh3lzvPWFc4RYsaHiJjr0MYEIqNTLxbn9iKaT02m
	uGL02oeu8Y1YmM+OLj3uco2nqb8n3fkPz2yR/hg6Gt70pQyN68RxwNcVgdPyKjC8mZlCmz9/GSx
	v0SE8X+acM2TRUJF5Ngs+Rb7Y7NchK3WFIHjdGwHkR97ABKZyE9fJoeTgsa9CqV0etKnnVj4nVj
	6elVIM5KxXQ+foVSTY6Q89xopg8YAUp8GHbVqgTTWpQqxYdXLekRMc8Lqh8P9GthZc4HvoaNclc
	y6GFPkBwU8OjJ2GWWoZmEDv29Q24KQbCxO59nQccSuLvqTvpy+OXsIoJS96QRM62+s8xa1HNrAt
	YWvoxyUbd3SbZtlH33IKUoUdvS+uHPuxr49/aIKUBbZ3ROZy+YDMRPyHuVtGQtexby15eVJ37o7
	dabXMVKE1r7Bh7KdanUxfbdUFD5wOsXQ2nohIYOta13a7QUbl/RV93gDFhWI7AJPEMIuZWDoxJe
	njhdkKY2iqcJLUJ0oOyVmpwZHrvpWNzsH9WxfbgQ3I+H9lCYjw==
X-Received: by 2002:a5d:5f89:0:b0:4b8:75e5:301d with SMTP id ffacd0b85a97d-4e5543b95c3mr3525123f8f.0.1797112974563;
        Sat, 12 Dec 2026 14:02:54 -0800 (PST)
Received: from m2.. ([37.142.157.219])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e64c6d92a3sm32466f8f.21.2026.12.12.14.02.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 14:02:54 -0800 (PST)
From: Michael Zaidman <michael.zaidman@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Raman Varabets <kernel-linux-20260610-80b7ab08@raman.v1.sg>,
	Germain Hebert <germain.hebert@ca.abb.com>,
	Christina Quast <contact@christina-quast.de>,
	Rio Liu <rio@r26.me>,
	Bruno Giacomazzi <brunoceg1@gmail.com>,
	linux-input@vger.kernel.org,
	linux-serial@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Michael Zaidman <michael.zaidman@gmail.com>,
	Andreas Boose <Andreas.Boose@almex.de>
Subject: [PATCH v5 11/16] HID: ft260: workaround for TN_189 errata endpoint STALL after enumeration
Date: Sun, 13 Dec 2026 00:02:17 +0200
Message-ID: <20261212220222.26874-12-michael.zaidman@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212220222.26874-1-michael.zaidman@gmail.com>
References: <20261212220222.26874-1-michael.zaidman@gmail.com>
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

FTDI errata TN_189 (Section 2.1) documents a silicon bug where the
FT260's USB interrupt endpoints are occasionally halted right after
enumeration. When this happens, Clear-Feature ENDPOINT_HALT does not
recover the endpoint and the only known recovery is a USB device reset.

Implement a workaround:

  1. ft260_check_intr_ep_health() observes the STALL by attempting an
     actual interrupt IN transfer. The FT260 does not honestly report
     its halt state via USB_REQ_GET_STATUS (returns 0 even when
     STALLed; confirmed separately by FTDI engineering [1] with a
     USB analyzer trace), so we cannot rely on it; instead we let the
     host controller return -EPIPE when it sees the STALL handshake.

  2. ft260_check_dev_responsive() catches the broader broken state
     where the interrupt endpoint may look healthy but the device
     still fails to respond to control transfers. A USB_REQ_GET_STATUS
     to the device with a short 500 ms timeout fails fast on a broken
     device, preventing later probe stages from hanging on usbhid's
     default 10 s timeouts and starving the usb_hub_wq workqueue.

  3. When either check fails, probe schedules a deferred work item
     and returns -ENODEV so that hub_event releases the device lock
     quickly. Both interfaces of a stalled chip fail their probe, so
     they share a per-chip struct ft260_chip, and only the first
     failing probe queues the work. The work item waits until no
     probe of the chip runs, retries usb_lock_device_for_reset() up
     to 10 times (~10 s; each attempt already polls for up to one
     second) before giving up, then unbinds all USB interfaces,
     calls usb_reset_device() and binds
     them again, to force usbhid to recreate the HID devices and
     trigger a fresh ft260_probe(). The unbind+rebind step is needed
     because usbhid's pre_reset and post_reset both return 0, so
     usb_reset_device() alone keeps usbhid bound to stale HID device
     state. The work clears the pending flag after the unbind, so a
     probe that fails after the reset can queue the next one.

An earlier version of this workaround, which reset the chip once per
interface, was tested by FTDI engineering [1] on a Raspberry Pi 4
Model B Rev 1.5 running Linux 6.12.62-v8+ on an xhci_hcd host, with the
FT260 connected at full-speed through a downstream USB 2.0 hub. Across
28,684 re-enumeration cycles, 350 cycles triggered the recovery path.
Two of those required two consecutive USB resets before the device
returned. All 28,684 cycles recovered to a fully functional state with
I2C and UART working end-to-end. This version, with the fixes below,
was tested on an Intel 9 Series xHCI host running Linux 7.3 with KASAN,
the FT260 in mode 3 at full speed behind a USB 2.0 hub, reset by its
RESETN pin. 180 of 14,601 cycles triggered the recovery path. In 178 of
them the chip was reset once. In the other two the endpoint halted
again after the reset, and a second reset recovered the chip. All
cycles recovered with I2C and UART working, and KASAN reported nothing.

Queue the work on a driver-owned ordered workqueue flushed on module
exit. Do not treat a GFP failure, in the driver or in usb_control_msg(),
as a TN_189 stall. Queue one reset per chip: a reset queued by the
second interface would tear down the chip that the first reset has
recovered, and a chip that never recovers would add two work items per
cycle. Do not cap the resets: a chip that stalls again after a reset
gets the next one. Before the unbind, wait for the probes of the chip
that are running. A probe that starts while a reset is pending fails
with -ENODEV before it uses the device; the rebind after the reset
probes the interface again. On insmod or on a sysfs bind,
ft260_probe() holds only the HID device lock. Without the wait, the
work can unbind the USB interface while ft260_probe() of that
interface runs, and the probe registers its tty, I2C adapter or
gpiochip on an interface that is being unbound.

Reported-by: Andreas Boose <Andreas.Boose@almex.de>
Closes: https://github.com/MichaelZaidman/hid-ft260/issues/40 [1]
Link: https://ftdichip.com/wp-content/uploads/2026/05/TN_189-FT260-Errata-Technical-Note.pdf
Signed-off-by: Michael Zaidman <michael.zaidman@gmail.com>

---
v2:
Fixes for the issues reported by Sashiko:
- Reset work queued on a driver-owned workqueue that is flushed on
  module exit, so the work does not run after the module is unloaded.
- No USB reset on -ENOMEM, so an allocation failure in probe is not
  taken as a TN_189 stall.

Left as is, reported by Sashiko:
- The number of resets in a row is not capped, because a chip that
  stalls again after a reset needs the next one; in the FTDI test,
  two of the 350 recoveries needed two resets in a row.

v3:
Fixes for the issues reported by Sashiko:
- One reset per chip: struct ft260_chip, shared by the two interfaces,
  is added here, so a reset queued by the second interface does not
  tear down the chip that the first reset has recovered.
- Interfaces unbound before the USB reset, not after, so the reset
  does not run while a failing probe stops usbhid and frees its URBs.
- -ENOMEM from usb_control_msg() returned as it is, not turned into
  -ENODEV and a reset.

v5:
Fixes for the issues reported by Sashiko:
- The reset work waits for the running probes of the chip before it
  unbinds the interfaces, and a probe that starts while a reset is
  pending fails with -ENODEV. On insmod or on a sysfs bind, the work
  could unbind an interface while its probe ran, and the probe then
  registered its subdevices on an interface that was being unbound.
---
 drivers/hid/hid-ft260.c | 416 +++++++++++++++++++++++++++++++++++++++-
 1 file changed, 412 insertions(+), 4 deletions(-)

diff --git a/drivers/hid/hid-ft260.c b/drivers/hid/hid-ft260.c
index 6a16221c0b4a..8a623efee649 100644
--- a/drivers/hid/hid-ft260.c
+++ b/drivers/hid/hid-ft260.c
@@ -19,6 +19,8 @@
 #include <linux/i2c.h>
 #include <linux/jiffies.h>
 #include <linux/kfifo.h>
+#include <linux/kref.h>
+#include <linux/list.h>
 #include <linux/math.h>
 #include <linux/minmax.h>
 #include <linux/module.h>
@@ -36,6 +38,7 @@
 #include <linux/tty_port.h>
 #include <linux/unaligned.h>
 #include <linux/usb.h>
+#include <linux/wait.h>
 #include <linux/workqueue.h>
 #include <linux/xarray.h>
 
@@ -470,8 +473,71 @@ struct ft260_device {
 	u16 gpio_en;
 	struct gpio_chip gc;
 	u16 gpio_uart_mode[FT260_GPIO_UART_MODES];
+	struct ft260_chip *chip;
 };
 
+/*
+ * The I2C and the UART interface of one chip are two HID devices, each
+ * with its own ft260_device. They share one ft260_chip, so that only
+ * one of them queues the TN_189 reset.
+ */
+struct ft260_chip {
+	struct list_head list;
+	struct kref kref;
+	struct usb_device *udev;
+	/* A TN_189 reset is queued; protected by ft260_chip_list_lock */
+	bool reset_pending;
+	/* ft260_probe() calls that passed the reset_pending check */
+	atomic_t probes;
+	wait_queue_head_t probe_wq;
+};
+
+static LIST_HEAD(ft260_chip_list);
+static DEFINE_MUTEX(ft260_chip_list_lock);
+
+static struct ft260_chip *ft260_chip_get(struct usb_device *udev)
+{
+	struct ft260_chip *chip;
+
+	mutex_lock(&ft260_chip_list_lock);
+	list_for_each_entry(chip, &ft260_chip_list, list) {
+		if (chip->udev == udev) {
+			kref_get(&chip->kref);
+			goto out;
+		}
+	}
+
+	chip = kzalloc_obj(*chip, GFP_KERNEL);
+	if (chip) {
+		kref_init(&chip->kref);
+		chip->udev = usb_get_dev(udev);
+		init_waitqueue_head(&chip->probe_wq);
+		list_add_tail(&chip->list, &ft260_chip_list);
+	}
+out:
+	mutex_unlock(&ft260_chip_list_lock);
+	return chip;
+}
+
+static void ft260_chip_release(struct kref *kref)
+{
+	struct ft260_chip *chip = container_of(kref, struct ft260_chip, kref);
+
+	list_del(&chip->list);
+	usb_put_dev(chip->udev);
+	kfree(chip);
+}
+
+static void ft260_chip_put(struct ft260_chip *chip)
+{
+	if (!chip)
+		return;
+
+	mutex_lock(&ft260_chip_list_lock);
+	kref_put(&chip->kref, ft260_chip_release);
+	mutex_unlock(&ft260_chip_list_lock);
+}
+
 static int ft260_hid_feature_report_get(struct hid_device *hdev,
 					u8 report_id, u8 *data, size_t len)
 {
@@ -2260,6 +2326,7 @@ static void ft260_uart_port_destroy(struct tty_port *tport)
 		mutex_unlock(&ft260_uart_ports_lock);
 	}
 
+	ft260_chip_put(port->chip);
 	kfree(port);
 }
 
@@ -2418,15 +2485,307 @@ static int ft260_uart_probe(struct ft260_device *dev,
 	return ret;
 }
 
+/*
+ * FT260 errata TN_189 Section 2.1: the USB interrupt endpoints are
+ * occasionally halted right after enumeration. When this happens:
+ *  - Standard Clear-Feature ENDPOINT_HALT does not recover the endpoint
+ *  - Subsequent communication with the device is dead
+ *  - The only known recovery is a USB device reset
+ *
+ * A separate finding from FTDI engineering (confirmed by USB analyzer
+ * trace while testing this workaround) is that the FT260 does NOT
+ * honestly report the halt state via USB_REQ_GET_STATUS: it returns 0
+ * even when the endpoint is STALLed. Detection must therefore observe
+ * the STALL handshake at the host controller level rather than ask
+ * the device.
+ *
+ * Recovery is performed by a deferred work item that unbinds all
+ * interfaces, resets the USB device and binds the interfaces again to
+ * force usbhid to destroy stale HID devices and create fresh ones,
+ * which triggers a new ft260_probe() that succeeds.
+ *
+ * https://ftdichip.com/wp-content/uploads/2026/05/TN_189-FT260-Errata-Technical-Note.pdf
+ */
+struct ft260_reset_work {
+	struct work_struct work;
+	struct usb_interface *usbif;
+	struct ft260_chip *chip;
+};
+
+static struct workqueue_struct *ft260_reset_wq;
+
+static void ft260_chip_reset_done(struct ft260_chip *chip)
+{
+	mutex_lock(&ft260_chip_list_lock);
+	chip->reset_pending = false;
+	mutex_unlock(&ft260_chip_list_lock);
+}
+
+/*
+ * On insmod or on a sysfs bind, ft260_probe() holds only the HID
+ * device lock. ft260_reset_and_rebind() can then unbind the USB
+ * interface while ft260_probe() of that interface runs, and the probe
+ * registers its tty, I2C adapter or gpiochip on an interface that is
+ * being unbound.
+ *
+ * To prevent this, ft260_probe() counts itself in chip->probes, and
+ * fails when a reset is already pending. ft260_reset_and_rebind()
+ * waits until chip->probes is 0 before it unbinds the interfaces.
+ */
+static bool ft260_chip_probe_begin(struct ft260_chip *chip)
+{
+	bool pending;
+
+	mutex_lock(&ft260_chip_list_lock);
+	pending = chip->reset_pending;
+	if (!pending)
+		atomic_inc(&chip->probes);
+	mutex_unlock(&ft260_chip_list_lock);
+	return !pending;
+}
+
+static void ft260_chip_probe_end(struct ft260_chip *chip)
+{
+	if (atomic_dec_and_test(&chip->probes))
+		wake_up(&chip->probe_wq);
+}
+
+static void ft260_reset_and_rebind(struct work_struct *ws)
+{
+	struct ft260_reset_work *rw =
+		container_of(ws, struct ft260_reset_work, work);
+	struct usb_interface *usbif = rw->usbif;
+	struct usb_device *usbdev = interface_to_usbdev(usbif);
+	struct usb_host_config *actconfig;
+	int ret, i, attempt;
+
+	wait_event(rw->chip->probe_wq, !atomic_read(&rw->chip->probes));
+
+	/*
+	 * Retry the device lock for up to ~10 seconds. The lock is held
+	 * by hub_event for the duration of device enumeration; with the
+	 * fast-fail responsiveness check in probe, both interfaces should
+	 * abort within ~1-2 seconds, after which the lock becomes free.
+	 * Each usb_lock_device_for_reset() attempt already polls for up to
+	 * one second internally.
+	 */
+	for (attempt = 0; attempt < 10; attempt++) {
+		ret = usb_lock_device_for_reset(usbdev, NULL);
+		if (ret >= 0)
+			break;
+		if (ret == -ENODEV || ret == -EHOSTUNREACH) {
+			dev_dbg(&usbif->dev,
+				"device gone before reset (%d), abort\n", ret);
+			ft260_chip_reset_done(rw->chip);
+			goto out;
+		}
+		/* -EBUSY: someone else holds the lock; retry. */
+	}
+	if (ret < 0) {
+		dev_err(&usbif->dev,
+			"failed to acquire USB device lock for reset after %d attempts: %d\n",
+			attempt, ret);
+		ft260_chip_reset_done(rw->chip);
+		goto out;
+	}
+
+	/*
+	 * usb_reset_device() keeps usbhid bound (its pre_reset/post_reset
+	 * both return 0) and does not re-trigger HID-level driver probing.
+	 * Unbind all USB interfaces, reset, and bind them again to force
+	 * usbhid to destroy stale HID devices and create new ones, which
+	 * triggers fresh ft260_probe() calls. After the wait at the top of
+	 * this function, no ft260_probe() of this chip runs past
+	 * ft260_chip_probe_begin() during the unbind.
+	 */
+	actconfig = usbdev->actconfig;
+	for (i = 0; actconfig && i < actconfig->desc.bNumInterfaces; i++) {
+		struct usb_interface *intf = actconfig->interface[i];
+
+		if (intf && intf->dev.driver)
+			device_release_driver(&intf->dev);
+	}
+
+	/*
+	 * No probe of the old enumeration runs now. A probe that fails
+	 * after this reset may queue the next one.
+	 */
+	ft260_chip_reset_done(rw->chip);
+
+	ret = usb_reset_device(usbdev);
+	if (ret < 0) {
+		dev_err(&usbif->dev, "USB reset failed: %d\n", ret);
+		usb_unlock_device(usbdev);
+		goto out;
+	}
+
+	actconfig = usbdev->actconfig;
+	for (i = 0; actconfig && i < actconfig->desc.bNumInterfaces; i++) {
+		struct usb_interface *intf = actconfig->interface[i];
+
+		if (!intf)
+			continue;
+		ret = device_attach(&intf->dev);
+		if (ret < 0)
+			dev_err(&intf->dev,
+				"failed to rebind USB interface: %d\n", ret);
+	}
+
+	usb_unlock_device(usbdev);
+out:
+	ft260_chip_put(rw->chip);
+	usb_put_intf(usbif);
+	kfree(rw);
+}
+
+/*
+ * Both interfaces of a stalled chip fail their probe. Queue one reset
+ * per chip: a second one would tear down the chip that the first one
+ * has recovered.
+ */
+static int ft260_schedule_reset(struct usb_interface *usbif)
+{
+	struct ft260_reset_work *rw;
+	struct ft260_chip *chip;
+	bool pending;
+
+	rw = kmalloc_obj(*rw, GFP_KERNEL);
+	if (!rw)
+		return -ENOMEM;
+
+	chip = ft260_chip_get(interface_to_usbdev(usbif));
+	if (!chip) {
+		kfree(rw);
+		return -ENOMEM;
+	}
+
+	mutex_lock(&ft260_chip_list_lock);
+	pending = chip->reset_pending;
+	chip->reset_pending = true;
+	mutex_unlock(&ft260_chip_list_lock);
+	if (pending) {
+		ft260_chip_put(chip);
+		kfree(rw);
+		return 0;
+	}
+
+	usb_get_intf(usbif);
+	rw->usbif = usbif;
+	rw->chip = chip;
+	INIT_WORK(&rw->work, ft260_reset_and_rebind);
+	queue_work(ft260_reset_wq, &rw->work);
+
+	return 0;
+}
+
+/*
+ * Detect whether the device's interrupt IN endpoint is in the STALL
+ * state described by TN_189. GET_STATUS is unreliable on the FT260
+ * (returns 0 even when halted, confirmed by FTDI with a USB analyzer
+ * trace), so observe the STALL handshake by attempting an actual
+ * interrupt IN transfer. The host controller returns -EPIPE when it
+ * receives a STALL handshake.
+ *
+ * Must be called before hid_hw_open() so it does not race against
+ * usbhid's own interrupt IN URB.
+ */
+static int ft260_check_intr_ep_health(struct hid_device *hdev)
+{
+	struct usb_interface *usbif = to_usb_interface(hdev->dev.parent);
+	struct usb_device *usbdev = interface_to_usbdev(usbif);
+	struct usb_host_interface *iface_desc = usbif->cur_altsetting;
+	struct usb_endpoint_descriptor *ep = NULL;
+	unsigned int pipe;
+	u8 *buf;
+	int ret, actual_length, i;
+
+	for (i = 0; i < iface_desc->desc.bNumEndpoints; i++) {
+		if (usb_endpoint_is_int_in(&iface_desc->endpoint[i].desc)) {
+			ep = &iface_desc->endpoint[i].desc;
+			break;
+		}
+	}
+	if (!ep)
+		return 0;
+
+	buf = kmalloc(FT260_REPORT_MAX_LEN, GFP_KERNEL);
+	if (!buf)
+		return -ENOMEM;
+
+	pipe = usb_rcvintpipe(usbdev, ep->bEndpointAddress);
+	ret = usb_interrupt_msg(usbdev, pipe, buf, FT260_REPORT_MAX_LEN,
+				&actual_length, 100);
+	kfree(buf);
+
+	if (ret == -EPIPE) {
+		hid_warn(hdev,
+			 "interrupt IN ep %#x halted (TN_189 errata), scheduling USB reset and rebind\n",
+			 ep->bEndpointAddress);
+		return -ENODEV;
+	}
+
+	return 0;
+}
+
+/*
+ * Quick check that the device responds to a standard control transfer.
+ * When the FT260 is in the buggy post-enumeration state, control
+ * transfers initiated by later probe stages (chip version retrieval,
+ * UART/I2C configuration, etc.) can hang for very long periods,
+ * starving the usb_hub_wq workqueue and preventing the reset work
+ * from acquiring the device lock.
+ *
+ * Issue USB_REQ_GET_STATUS to the device (any compliant USB device
+ * must answer immediately) with a short explicit timeout. If it
+ * fails, treat the device as broken and bail out before reaching
+ * anything that can block.
+ *
+ * The interrupt-endpoint health check above only catches STALLs on
+ * the interrupt IN path; this check catches the broader broken state
+ * that affects the other interface even when its interrupt endpoint
+ * happens to look healthy.
+ */
+static int ft260_check_dev_responsive(struct hid_device *hdev)
+{
+	struct usb_interface *usbif = to_usb_interface(hdev->dev.parent);
+	struct usb_device *usbdev = interface_to_usbdev(usbif);
+	__le16 *status;
+	int ret;
+
+	status = kmalloc_obj(*status, GFP_KERNEL);
+	if (!status)
+		return -ENOMEM;
+
+	ret = usb_control_msg(usbdev, usb_rcvctrlpipe(usbdev, 0),
+			      USB_REQ_GET_STATUS,
+			      USB_DIR_IN | USB_RECIP_DEVICE,
+			      0, 0, status, sizeof(*status), 500);
+	kfree(status);
+	if (ret == -ENOMEM)
+		return ret;
+
+	if (ret < 0) {
+		hid_warn(hdev,
+			 "device unresponsive to GET_STATUS (%d), suspected TN_189 errata, scheduling USB reset and rebind\n",
+			 ret);
+		return -ENODEV;
+	}
+
+	return 0;
+}
+
 static int ft260_probe(struct hid_device *hdev, const struct hid_device_id *id)
 {
 	struct ft260_device *dev;
+	struct usb_interface *usbif;
 	struct ft260_get_chip_version_report version;
 	struct ft260_get_system_status_report cfg;
 	int ret;
 
 	if (!hid_is_usb(hdev))
 		return -EINVAL;
+
+	usbif = to_usb_interface(hdev->dev.parent);
 	/*
 	 * We cannot use devm_kzalloc here because the port has to survive
 	 * until destroy function call.
@@ -2442,18 +2801,51 @@ static int ft260_probe(struct hid_device *hdev, const struct hid_device_id *id)
 	spin_lock_init(&dev->read_lock);
 	init_completion(&dev->wait);
 
+	dev->chip = ft260_chip_get(interface_to_usbdev(usbif));
+	if (!dev->chip) {
+		ret = -ENOMEM;
+		goto hid_fail;
+	}
+
+	if (!ft260_chip_probe_begin(dev->chip)) {
+		hid_dbg(hdev, "TN_189 reset pending, wait for the rebind\n");
+		ret = -ENODEV;
+		goto hid_fail;
+	}
+
 	ret = hid_parse(hdev);
 	if (ret) {
 		hid_err(hdev, "failed to parse HID\n");
-		goto hid_fail;
+		goto err_probe_end;
 	}
 
 	ret = hid_hw_start(hdev, 0);
 	if (ret) {
 		hid_err(hdev, "failed to start HID HW\n");
-		goto hid_fail;
+		goto err_probe_end;
 	}
 
+	/*
+	 * TN_189 errata workaround: bail out fast on a broken device so
+	 * that hub_event releases the device lock quickly, allowing the
+	 * scheduled reset work to acquire it and recover the device.
+	 */
+	ret = ft260_check_intr_ep_health(hdev);
+	if (ret == -ENODEV) {
+		ft260_schedule_reset(usbif);
+		goto err_hid_stop;
+	}
+	if (ret)
+		goto err_hid_stop;
+
+	ret = ft260_check_dev_responsive(hdev);
+	if (ret == -ENODEV) {
+		ft260_schedule_reset(usbif);
+		goto err_hid_stop;
+	}
+	if (ret)
+		goto err_hid_stop;
+
 	ret = hid_hw_open(hdev);
 	if (ret) {
 		hid_err(hdev, "failed to open HID HW\n");
@@ -2486,11 +2878,13 @@ static int ft260_probe(struct hid_device *hdev, const struct hid_device_id *id)
 			goto err_uart;
 	}
 
+	ft260_chip_probe_end(dev->chip);
 	return 0;
 
 err_uart:
 	hid_hw_close(hdev);
 	hid_hw_stop(hdev);
+	ft260_chip_probe_end(dev->chip);
 	tty_port_put(&dev->port);
 	return ret;
 
@@ -2498,7 +2892,10 @@ static int ft260_probe(struct hid_device *hdev, const struct hid_device_id *id)
 	hid_hw_close(hdev);
 err_hid_stop:
 	hid_hw_stop(hdev);
+err_probe_end:
+	ft260_chip_probe_end(dev->chip);
 hid_fail:
+	ft260_chip_put(dev->chip);
 	kfree(dev);
 alloc_fail:
 	return ret;
@@ -2537,10 +2934,12 @@ static void ft260_remove(struct hid_device *hdev)
 	hid_hw_close(hdev);
 	hid_hw_stop(hdev);
 
-	if (dev->iface_type == FT260_IFACE_UART)
+	if (dev->iface_type == FT260_IFACE_UART) {
 		ft260_uart_port_put(dev);
-	else
+	} else {
+		ft260_chip_put(dev->chip);
 		kfree(dev);
+	}
 }
 
 static int ft260_raw_event(struct hid_device *hdev, struct hid_report *report,
@@ -2645,6 +3044,12 @@ static int __init ft260_driver_init(void)
 		goto err_reg_driver;
 	}
 
+	ft260_reset_wq = alloc_ordered_workqueue("hid-ft260-reset", 0);
+	if (!ft260_reset_wq) {
+		ret = -ENOMEM;
+		goto err_reg_driver_unreg;
+	}
+
 	ret = hid_register_driver(&ft260_driver);
 	if (ret) {
 		pr_err("hid_register_driver failed: %d\n", ret);
@@ -2654,6 +3059,8 @@ static int __init ft260_driver_init(void)
 	return 0;
 
 err_reg_hid:
+	destroy_workqueue(ft260_reset_wq);
+err_reg_driver_unreg:
 	tty_unregister_driver(ft260_tty_driver);
 err_reg_driver:
 	tty_driver_kref_put(ft260_tty_driver);
@@ -2664,6 +3071,7 @@ static int __init ft260_driver_init(void)
 static void __exit ft260_driver_exit(void)
 {
 	hid_unregister_driver(&ft260_driver);
+	destroy_workqueue(ft260_reset_wq);
 	tty_unregister_driver(ft260_tty_driver);
 	tty_driver_kref_put(ft260_tty_driver);
 	xa_destroy(&ft260_uart_ports);
-- 
2.43.0

