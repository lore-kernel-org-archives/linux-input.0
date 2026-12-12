Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797112960;
	b=PlxF0yxvJ30o3twmFasA6Uth5NGYYIvk06ljGHQjkLzs7xyORKdPYqxLG+IcYBa9jHPk
	 QicNOGkVm8iIm1bOAEqvXbMNjjUE3RvN/3kll7RQ5PcO6GCMcVTVpufhPwJEU2Ku09Uvy
	 ffGWkJkGD/4Pk2lSsZABDLZJTUfTeFbopAhZE28D/0OgcHn2Oo10hk/IXiwqg8y3DNm8u
	 MocFhdXbRfRton70lnE3Ru0N/la6LyA0IpqFKr+pmoaLGPo6qsMX/H7mLbeBLAZDDd4VG
	 z0z9nvDfw6P/4fa/O17+Rb5H6Ky+SvNcgGP3kv21QtuRwrH+TjPgiLoIULy40IAeLhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797112960;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=u+VBQsD34Ch0rA3aI86/o16tAlXjW/yQckhhiY4fOYk=;
	b=OaNXRHN56vmIdxbuwmz/llz39WmcIKAB7S6qW7R25kzZb9f1nfVCYWs41ju5MtcosgdP
	 0tPNLFR62xDUfIq6Ow0Wszygicx4zsZRBCZ4Kus2HMm/v7VybZE+tPGCrWFBAFsv707rx
	 N0Urg/pkTvzPf3MFHX3jcanIs3b50JbajuTgt8aV0VAxEnc1NRGLT+Ixbg0cJq4lvAmW8
	 6mhA8hAuyV+ahlGNByrtkAvvXcNaO6T8CG3PRcwAbENj2FQWjTA88/Nu9lYwFjpcMOfed
	 DiukLAbzY2SYQAtSf7HU566yM/T1bhbUjzMNZ/tzAgIKMEycB9jFckU8aAlNFSnmp0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zf+K46Dd;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 584C5606A336
	for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 22:02:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 584C5606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zf+K46Dd
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4deb7e5518aso1645658f8f.2
        for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 14:02:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797112957; x=1797717757; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u+VBQsD34Ch0rA3aI86/o16tAlXjW/yQckhhiY4fOYk=;
        b=Zf+K46DdKJhhPaK0y/jaSVuFLlrYwpBP5qw/CWX+mvB+EH74wKktLvO/7nwAkjuOUW
         DRHps5IYj5D0d29U868Eshx2HAmWcYq+xzyW6JyCmdXDD3yIQ/lPzr+RrNeZXARfmGT2
         0vDCX3QPN+5Hy1F7T5yYh+JcNIQc/Nq1w30eyo6wcu4CSxWSx0JoR7/RigfokgCHEPCh
         yfoyP9yYMlEU2yf8tTFAU7aG7Ev1ti7q/ZP9JI6fWISs5MBrzAdbteN2TOUypylx1vRQ
         Te8KDnvO8r9neZOeA17b1ENny3hJs2Rc5EBouI4uxRdbtTrVi+sVTXKAYE6pm556jsvD
         118A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797112957; x=1797717757;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=u+VBQsD34Ch0rA3aI86/o16tAlXjW/yQckhhiY4fOYk=;
        b=lD5BKRKfFh7CwTGtYh+zJaUyeO4LDd2urNweKRZMsRT9BxgPwYulCeD1E44TjC9ozi
         pElmG4d94/7f/SPmAUJStevCew06BVuH7NN+reTcGCIz4bC7AwqHKoNdT27e0TFfGePF
         JgfrCsfjTNZXOeR2B4afn2HbpYCHGpjvv6Iv/JPHzoIfmtuvUuCy3n/jZZyqTLXyae03
         rw3WzDIVtHKgNN8SXFd+p+aXEaJdSVVAnBUPHVuwpnwfxaSqfea/xSAITIlssD4/b0sw
         x4YZ1oHu9qX/qwAaR1e76i8i/QDFWb7XLHiYsicsyj24CUW522D/cyy9HV8C+d85j/WV
         MYIg==
X-Forwarded-Encrypted: i=1; AL+hErHHNr0cOZ9w/JHPvSf0dAiCUElqoika82H8379WKexI7Oku3rWkPeX6gOwOjZWhuPZzLVnvqaYddXv/iA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFDH8F4oF2QI+7FN4STGppxgjcgvdEntH2NO70Ag54SSUv2h78n
	SQ+8xRqJgbKDu+rFZ9h9bd05Xyk7G71GrHLgQTEmR5Z9cNbkplVTwQhh
X-Gm-Gg: AZFdTZce6Dw0ATaEL43RxV+OMwAKGcH5MZWSHiYENNEfiDNFI7llQefwEjJsmFzcFln
	iIEI32eS6i1bQ9Ku3+G0yXaSpjW9RMEzN027ZdgyR+KHhutKwyxfztMLnAozPZPx492BXvWvRZv
	ZlRCsT3EhCqB6/g4qABeM9xDidQr6sESYGW3DaRSnoi2kGitKpfJ1yEFzJnBNDh2BmovZcHyWaO
	E/lmhWpmQoxvc+dyQJjAPAUU7uFor0F5NTKu7p8cB7ITf0O+tVXsAoPSh6Hf0LfcFrOMNCzSSp3
	9z9cFCNPqNfe/VLTIskR/aVYBN/xnXJnAxF02FQ5FgaG/AXY1LU594+rINlxetjtTkb7/i8cpiL
	/av9eNzKYdvIezaA3q0FLkDy2+TNbkcvlxhN3XrJkoZq8CzL9URCOS63TGWkv7akF1BVcQra5fm
	Upa1v8/PJvVvWW4JD+PfvY2KnTD2047rvlbuQbrHPZDa4/myuzGgQYy2apNPkZUt10rtXXRcWRG
	VTDHu4NIlCVMHL6jsdGTqAqvylueHM2recLPp+vSaLv2W3dAyobJtDh8783VOYRhPiLFmIhyIaY
	yYlRLKhg1v9bF+deyHPCO5SkpJwermTsDYPw3rc1dMdREN4S6Q==
X-Received: by 2002:a05:6000:40c9:b0:491:68e2:bf2f with SMTP id ffacd0b85a97d-4e55a8ce57bmr3149038f8f.52.1797112956539;
        Sat, 12 Dec 2026 14:02:36 -0800 (PST)
Received: from m2.. ([37.142.157.219])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e64c6d92a3sm32466f8f.21.2026.12.12.14.02.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 14:02:36 -0800 (PST)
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
	Michael Zaidman <michael.zaidman@gmail.com>
Subject: [PATCH v5 02/16] HID: ft260: uart: fix serial driver
Date: Sun, 13 Dec 2026 00:02:08 +0200
Message-ID: <20261212220222.26874-3-michael.zaidman@gmail.com>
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

The previous commit, "HID: ft260: add serial driver", ports Christina
Quast's v4 serial driver. Fix that driver so that it works reliably
on hardware. The fixes are kept in this patch, so that the previous
commit stays Christina Quast's v4 under her authorship. Review
findings on its code are fixed here too.

The UART and I2C paths shared write_buf without proper separation,
so concurrent use could corrupt transfers on both channels. Give
UART its own TX buffer. The write request report is now built in
that fixed per-port buffer, so its payload member becomes a fixed
FT260_WR_UART_DATA_MAX (60) array rather than a __counted_by()
flexible array, which describes a runtime-counted allocation this
path no longer makes.

The FT260 enters power-save after ~5s idle, which drops RX data at
higher baud rates. Keep a timed dummy wakeup, but only when needed:
skip it at 4800 baud or less and when EEPROM disables power-save;
avoid configuring baud or disabling the workaround twice. Arm the timer
when a baud change or the start of a tty session enables the
workaround.
Otherwise the chip can enter power-save before the first RX character
arrives, and that character is lost.

The received report length was validated against the actual HID report
size only on the I2C path. The UART path instead bounded the
device-supplied length against FT260_RD_DATA_MAX (180), which is the
maximum I2C read payload, not a bound on the report buffer. As a UART
payload cannot exceed FT260_WR_UART_DATA_MAX (60) bytes, a report
claiming more would make ft260_uart_receive_chars() push data past the
end of the report buffer into the tty flip buffer. Validate the length
against the received report size once, before dispatching on the report
type, and drop the two now-redundant FT260_RD_DATA_MAX checks.

Also fix RX data loss after reopening the device, improve TX
throughput, simplify HID interface-type detection, use kfifo_avail
for write-room, and ignore spurious UART interrupt status (0xb1)
reports instead of treating them as errors.

Also includes cleanup and refactoring to match the rest of the driver
style: sort the includes and include the header of each kernel API
that the driver uses, with hid.h in place of hidraw.h; replace the
kfifo_*_locked aliases with kfifo_*_spinlocked; and drop the
parentheses around single-value defines, which coding-style asks for
only when the value is an expression.

This replaces the UART bring-up fix series:
https://lore.kernel.org/all/20240210215147.77629-1-michael.zaidman@gmail.com/

Do not treat UART interrupt status (0xB1) as a payload length. When
re-enabling the power-save wakeup workaround after a baud change,
re-arm the timer.

Shut the wakeup timer down and cancel its work in
ft260_uart_port_remove(), before the tty hangup. A tty call during
removal can then not re-arm the timer, and the probe error path also
cancels the work. Return -ENODEV for an unknown chip mode, so that
probe does not return 0 after it frees dev.

Keep the ports in an XArray. xa_alloc() gives a new port the lowest
free index, so a re-added port does not get an index that is in use.
A port leaves the XArray only in its ->destruct, after the last close
of its tty, so a new device cannot get the index of a tty that is
still open. When all UART_COUNT_MAX indexes are in use, xa_alloc()
returns -EBUSY and the probe fails with it.

ft260_uart_port_remove() marks the port as removed first. Then
ft260_uart_port_get(), ft260_uart_port_activate() and
ft260_uart_change_speed() refuse it, so an open or a reopen that races
with the unplug does not use the freed HID device.

Use the xmit_fifo of the tty port in place of an own kfifo.
tty_port_alloc_xmit_buf() allocates it at probe, and
tty_port_destructor() frees it at the last reference to the port.

Send UART data from a work item. The tty write() callback may not
sleep, and sending a USB report sleeps. The work item is the only user
of the TX buffer. It takes data out of the FIFO before it builds a
report and stops when the FIFO is empty, so a FIFO reset cannot make
it loop. When it is done, it wakes up the writers. In
ft260_uart_port_remove(), the work is disabled after the tty hangup,
which waits for a running write(). The FIFO is freed only later, at
the last reference to the port, so neither of them uses the FIFO
after it is freed.

If an output report fails, drop the data left in the FIFO, because
nothing sends it later and tcdrain() would wait for it. Add
.flush_buffer, so that a hangup empties the FIFO too.

Register the tty device last in ft260_uart_probe(), so that userspace
cannot open it before the UART is configured.

Pass UART reports to the tty code only on the UART interface. The I2C
interface has no initialized tty port.

A UART report carries at most 60 data bytes after a 2-byte header, and
the UART report IDs end at 0xFE (AN_394, sections 4.3 and 4.6.2). Limit
a TX report to 60 bytes, so that 61 or 62 bytes do not give the
undefined report ID 0xFF.

Report 0xE1 is defined as FT260_UART_RI_DCD_STATUS, but AN_394 section
4.3 lists 0xE2 for "UART RI and DCD Status". Correct the value. The
macro has no user.

Signed-off-by: Michael Zaidman <michael.zaidman@gmail.com>

---
v2:
Fixes for the issues reported by Sashiko: 0xB1 length check,
wakeup timer re-arm.

v3:
Fixes for the issues reported by Sashiko in code that comes from
patch 1:
- Wakeup timer shut down and its work cancelled in
  ft260_uart_port_remove(), so a tty call during removal cannot
  re-arm it; the probe error path also cancels the work.
- -ENODEV for an unknown chip mode, so probe does not return 0 after
  it frees dev.
- Port list sorted by index, so a re-added port does not get an index
  that is in use.
- TX from a work item, because write() may not sleep; no shared
  buffer, no endless loop on a FIFO reset; disabled before the FIFO is
  freed.
- TTY registered last, so userspace cannot open it before the UART is
  configured.
- UART reports passed to the tty code only on the UART interface; the
  I2C interface has no tty port.

Fixes for the issues reported by Sashiko in code that v2 of this
patch added:
- TX report limited to 60 bytes, so 61 or 62 bytes do not give the
  undefined report ID 0xFF.
- Unneeded ft260_uart_wakeup() prototype removed, changelog text
  corrected.
- port_activate() sets the wakeup workaround from the baud rate and
  arms the timer only when it is on, as ft260_uart_change_speed() does.

v4:
Fixes for the issues reported by Sashiko on patches 1 and 2, all in
code that comes from patch 1:
- Port marked as removed at unplug; port get, activate and the speed
  change refuse it, so an open that races with the unplug does not
  use the freed HID device.
- Port taken off the list only in ->destruct, so a new device does
  not get the index of a tty that is still open.
- FIFO reset after a failed output report, and .flush_buffer added,
  so tcdrain() and TCSETSW do not wait for data that is never sent.
- Probe fails with -ENOSPC when all tty indexes are in use, in place
  of a WARN_ON in tty_port_link_device().

v5:
Fixes for the issues reported by Sashiko on this patch, all in code
that comes from patch 1:
- TTY_DRIVER_RESET_SAVED_TERMIOS set, so the tty of a replugged chip
  starts at 9600 8N1, as the chip does, and does not get the termios
  saved for the same index.
- xmit_fifo_lock taken with spin_lock_irqsave() at all sites, because
  a line discipline can call ->write from softirq or timer context.
- write_room() and chars_in_buffer() read the FIFO under
  xmit_fifo_lock, so a FIFO reset cannot give a count out of range.
- ft260_uart_install() calls tty_port_install(), and the port is
  added just before the tty is registered, so an open does not get a
  NULL port or the port of a removed device from driver->ports[].

Changes suggested by Jiri Slaby in his review of patch 1:
- Includes sorted. Each API header is included directly, in the first
  patch that uses it, and hid.h replaces hidraw.h.
- The TX FIFO is port.xmit_fifo, one page from
  tty_port_alloc_xmit_buf(), in place of an own kfifo.
- The ports are in an XArray in place of the sorted list. The reply
  to v4 proposed an IDR, but checkpatch --strict reports DEFINE_IDR as
  deprecated and asks for DEFINE_XARRAY. When all tty indexes are in
  use, the probe fails with -EBUSY from xa_alloc(), in place of
  -ENOSPC.
- spin_lock_init() of xmit_fifo_lock moved from ft260_uart_add_port()
  to ft260_uart_probe(), next to the other port setup. It replaces the
  FIXME line about kfifo locking, which patch 3 removed in v4.
- ft260_uart_proc_show() skips an empty index with continue, and each
  seq_printf() is on one line.
- ft260_driver_init() prints PTR_ERR() with %ld, without the (int)
  cast.
- The I2C hid_err() and pr_info() of the base driver are not changed
  here any more; see the v5 notes of patches 1 and 6.
---
 drivers/hid/hid-ft260.c | 623 ++++++++++++++++++++++++----------------
 1 file changed, 372 insertions(+), 251 deletions(-)

diff --git a/drivers/hid/hid-ft260.c b/drivers/hid/hid-ft260.c
index 9f8ccb75f4fa..6d11873cc11b 100644
--- a/drivers/hid/hid-ft260.c
+++ b/drivers/hid/hid-ft260.c
@@ -1,6 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0-only
 /*
- * hid-ft260.c - FTDI FT260 USB HID to I2C host bridge
+ * FTDI FT260 USB HID to I2C/UART host bridge
  *
  * Copyright (c) 2021, Michael Zaidman <michaelz@xsightlabs.com>
  *
@@ -9,20 +9,32 @@
  */
 
 #include "hid-ids.h"
-#include <linux/hidraw.h>
+#include <linux/capability.h>
+#include <linux/completion.h>
+#include <linux/delay.h>
+#include <linux/device.h>
+#include <linux/hid.h>
 #include <linux/i2c.h>
+#include <linux/jiffies.h>
+#include <linux/kfifo.h>
+#include <linux/minmax.h>
 #include <linux/module.h>
-#include <linux/usb.h>
+#include <linux/mutex.h>
+#include <linux/seq_file.h>
 #include <linux/serial.h>
 #include <linux/serial_core.h>
-#include <linux/kfifo.h>
+#include <linux/slab.h>
+#include <linux/spinlock.h>
+#include <linux/sysfs.h>
+#include <linux/timer.h>
+#include <linux/tty.h>
+#include <linux/tty_driver.h>
 #include <linux/tty_flip.h>
-#include <linux/minmax.h>
+#include <linux/tty_port.h>
 #include <linux/unaligned.h>
-
-#define UART_COUNT_MAX		4	/* Number of UARTs this driver can handle */
-#define FIFO_SIZE	256
-#define TTY_WAKEUP_WATERMARK	(FIFO_SIZE / 2)
+#include <linux/usb.h>
+#include <linux/workqueue.h>
+#include <linux/xarray.h>
 
 #ifdef DEBUG
 static int ft260_debug = 1;
@@ -38,11 +50,14 @@ MODULE_PARM_DESC(debug, "Toggle FT260 debugging messages");
 			pr_info("%s: " format, __func__, ##arg);	  \
 	} while (0)
 
-#define FT260_REPORT_MAX_LENGTH (64)
-#define FT260_I2C_DATA_REPORT_ID(len) (FT260_I2C_REPORT_MIN + (len - 1) / 4)
-#define FT260_UART_DATA_REPORT_ID(len) (FT260_UART_REPORT_MIN + (len - 1) / 4)
+#define FT260_REPORT_MAX_LEN 64
+#define FT260_DATA_REPORT_ID(min, len) (min + (len - 1) / 4)
+#define FT260_I2C_DATA_REPORT_ID(len) \
+		FT260_DATA_REPORT_ID(FT260_I2C_REPORT_MIN, len)
+#define FT260_UART_DATA_REPORT_ID(len) \
+		FT260_DATA_REPORT_ID(FT260_UART_REPORT_MIN, len)
 
-#define FT260_WAKEUP_NEEDED_AFTER_MS (4800) /* 5s minus 200ms margin */
+#define FT260_WAKEUP_NEEDED_AFTER_MS 4800 /* 5s minus 200ms margin */
 
 /*
  * The ft260 input report format defines 62 bytes for the data payload, but
@@ -55,8 +70,9 @@ MODULE_PARM_DESC(debug, "Toggle FT260 debugging messages");
  * of I2C for potentially troublesome amounts of time, we select the maximum
  * read payload length to be 180 bytes.
  */
-#define FT260_RD_DATA_MAX (180)
-#define FT260_WR_DATA_MAX (60)
+#define FT260_RD_DATA_MAX 180
+#define FT260_WR_I2C_DATA_MAX 60
+#define FT260_WR_UART_DATA_MAX 60
 
 /*
  * Device interface configuration.
@@ -90,8 +106,8 @@ enum {
 	FT260_I2C_REPORT_MAX		= 0xDE,
 	FT260_GPIO			= 0xB0,
 	FT260_UART_INTERRUPT_STATUS	= 0xB1,
-	FT260_UART_STATUS		= 0xE0,
-	FT260_UART_RI_DCD_STATUS	= 0xE1,
+	FT260_UART_SETTINGS		= 0xE0,
+	FT260_UART_RI_DCD_STATUS	= 0xE2,
 	FT260_UART_REPORT_MIN		= 0xF0,
 	FT260_UART_REPORT_MAX		= 0xFE,
 };
@@ -144,7 +160,7 @@ enum {
 	FT260_FLAG_START_STOP_REPEATED	= 0x07,
 };
 
-/* Return values for ft260_get_interface_type func */
+/* USB interface type values */
 enum {
 	FT260_IFACE_NONE,
 	FT260_IFACE_I2C,
@@ -190,6 +206,18 @@ struct ft260_get_i2c_status_report {
 	u8 reserved;
 } __packed;
 
+struct ft260_get_uart_settings_report {
+	u8 report;		/* FT260_UART_SETTINGS */
+	u8 flow_ctrl;		/* 0 - OFF; 1 - RTS_CTS, 2 - DTR_DSR, */
+				/* 3 - XON_XOFF, 4 - No flow control */
+	/* The baudrate field is unaligned */
+	__le32 baudrate;	/* little endian, 9600 = 0x2580, 19200 = 0x4B00 */
+	u8 data_bit;		/* 7 or 8 */
+	u8 parity;		/* 0: no parity, 1: odd, 2: even, 3: high, 4: low */
+	u8 stop_bit;		/* 0: one stop bit, 2: 2 stop bits */
+	u8 breaking;		/* 0: no break */
+} __packed;
+
 /* Feature Out reports */
 
 struct ft260_set_system_clock_report {
@@ -229,7 +257,7 @@ struct ft260_i2c_write_request_report {
 	u8 address;		/* 7-bit I2C address */
 	u8 flag;		/* I2C transaction condition */
 	u8 length;		/* data payload length */
-	u8 data[FT260_WR_DATA_MAX]; /* data payload */
+	u8 data[FT260_WR_I2C_DATA_MAX]; /* data payload */
 } __packed;
 
 struct ft260_i2c_read_request_report {
@@ -246,18 +274,19 @@ struct ft260_input_report {
 } __packed;
 
 /* UART reports */
+
 struct ft260_uart_write_request_report {
 	u8 report;		/* FT260_UART_REPORT */
 	u8 length;		/* data payload length */
-	u8 data[] __counted_by(length);	/* variable data payload */
+	u8 data[FT260_WR_UART_DATA_MAX]; /* data payload */
 } __packed;
 
-struct ft260_configure_uart_request {
+struct ft260_configure_uart_request_report {
 	u8 report;		/* FT260_SYSTEM_SETTINGS */
 	u8 request;		/* FT260_SET_UART_CONFIG */
 	u8 flow_ctrl;		/* 0: OFF, 1: RTS_CTS, 2: DTR_DSR */
 				/* 3: XON_XOFF, 4: No flow ctrl */
-	/* The baudrate field is unaligned: */
+	/* The baudrate field is unaligned */
 	__le32 baudrate;	/* little endian, 9600 = 0x2580, 19200 = 0x4B00 */
 	u8 data_bit;		/* 7 or 8 */
 	u8 parity;		/* 0: no parity, 1: odd, 2: even, 3: high, 4: low */
@@ -304,6 +333,11 @@ enum {
 #define FT260_UART_CFG_BAUD_MIN 1200
 #define FT260_UART_CFG_BAUD_MAX 12000000
 
+#define FT260_UART_EN_PW_SAVE_BAUD 4800
+
+#define UART_COUNT_MAX 4 /* Number of supported UARTs */
+#define FT260_UART_INDEX_INVALID UART_COUNT_MAX
+
 static const struct hid_device_id ft260_devices[] = {
 	{ HID_USB_DEVICE(USB_VENDOR_ID_FUTURE_TECHNOLOGY,
 			 USB_DEVICE_ID_FT260) },
@@ -314,25 +348,24 @@ MODULE_DEVICE_TABLE(hid, ft260_devices);
 struct ft260_device {
 	struct i2c_adapter adap;
 	struct hid_device *hdev;
-
-	bool ft260_is_serial;
-	struct list_head device_list;
-
-	/* tty_port lifetime is equal to device lifetime */
+	int iface_type;
 	struct tty_port port;
+	/* tty port index */
 	unsigned int index;
-	struct kfifo xmit_fifo;
-	/* write_lock: lock to serialize access to xmit fifo */
-	spinlock_t write_lock;
+	/* Protects port.xmit_fifo */
+	spinlock_t xmit_fifo_lock;
 	struct uart_icount icount;
-
 	struct timer_list wakeup_timer;
 	struct work_struct wakeup_work;
+	struct work_struct tx_work;
 	bool reschedule_work;
-
+	bool power_saving_en;
+	/* UART: set by ft260_uart_port_remove() under lock */
+	bool removed;
 	struct completion wait;
 	struct mutex lock;
-	u8 write_buf[FT260_REPORT_MAX_LENGTH];
+	u8 i2c_wr_buf[FT260_REPORT_MAX_LEN];
+	u8 uart_wr_buf[FT260_REPORT_MAX_LEN];
 	unsigned long need_wakeup_at;
 	/* Protects read_buf, read_idx and read_len against ft260_raw_event() */
 	spinlock_t read_lock;
@@ -343,8 +376,7 @@ struct ft260_device {
 };
 
 static int ft260_hid_feature_report_get(struct hid_device *hdev,
-					unsigned char report_id, u8 *data,
-					size_t len)
+					u8 report_id, u8 *data, size_t len)
 {
 	u8 *buf;
 	int ret;
@@ -516,7 +548,7 @@ static int ft260_i2c_write(struct ft260_device *dev, u8 addr, u8 *data,
 	int ret, wr_len, idx = 0;
 	struct hid_device *hdev = dev->hdev;
 	struct ft260_i2c_write_request_report *rep =
-		(struct ft260_i2c_write_request_report *)dev->write_buf;
+		(struct ft260_i2c_write_request_report *)dev->i2c_wr_buf;
 
 	if (len < 1)
 		return -EINVAL;
@@ -524,12 +556,12 @@ static int ft260_i2c_write(struct ft260_device *dev, u8 addr, u8 *data,
 	rep->flag = FT260_FLAG_START;
 
 	do {
-		if (len <= FT260_WR_DATA_MAX) {
+		if (len <= FT260_WR_I2C_DATA_MAX) {
 			wr_len = len;
 			if (flag == FT260_FLAG_START_STOP)
 				rep->flag |= FT260_FLAG_STOP;
 		} else {
-			wr_len = FT260_WR_DATA_MAX;
+			wr_len = FT260_WR_I2C_DATA_MAX;
 		}
 
 		rep->report = FT260_I2C_DATA_REPORT_ID(wr_len);
@@ -565,7 +597,7 @@ static int ft260_smbus_write(struct ft260_device *dev, u8 addr, u8 cmd,
 	int len = 4;
 
 	struct ft260_i2c_write_request_report *rep =
-		(struct ft260_i2c_write_request_report *)dev->write_buf;
+		(struct ft260_i2c_write_request_report *)dev->i2c_wr_buf;
 
 	if (data_len >= sizeof(rep->data))
 		return -EINVAL;
@@ -585,6 +617,8 @@ static int ft260_smbus_write(struct ft260_device *dev, u8 addr, u8 cmd,
 		  rep->report, addr, cmd, rep->length, len);
 
 	ret = ft260_hid_output_report_check_status(dev, (u8 *)rep, len);
+	if (ret < 0)
+		hid_err(dev->hdev, "%s: failed with %d\n", __func__, ret);
 
 	return ret;
 }
@@ -937,27 +971,28 @@ static int ft260_get_interface_type(struct hid_device *hdev, struct ft260_device
 	ft260_dbg("i2c_enable: 0x%02x\n", cfg.i2c_enable);
 	ft260_dbg("uart_mode:  0x%02x\n", cfg.uart_mode);
 
-	dev->ft260_is_serial = false;
+	dev->power_saving_en = cfg.power_saving_en;
 
 	switch (cfg.chip_mode) {
 	case FT260_MODE_ALL:
 	case FT260_MODE_BOTH:
-		if (interface == 1) {
+		if (interface == 1)
 			ret = FT260_IFACE_UART;
-			dev->ft260_is_serial = true;
-		} else {
+		else
 			ret = FT260_IFACE_I2C;
-		}
 		break;
 	case FT260_MODE_UART:
 		ret = FT260_IFACE_UART;
-		dev->ft260_is_serial = true;
 		break;
 	case FT260_MODE_I2C:
 		ret = FT260_IFACE_I2C;
 		break;
+	default:
+		hid_err(hdev, "unknown chip mode: %d\n", cfg.chip_mode);
+		return -ENODEV;
 	}
 
+	dev->iface_type = ret;
 	return ret;
 }
 
@@ -1101,44 +1136,54 @@ static const struct attribute_group ft260_attr_group = {
 	}
 };
 
-/***
- * START Serial dev part
- */
-static DEFINE_MUTEX(ft260_uart_list_lock);
-static LIST_HEAD(ft260_uart_device_list);
+static DEFINE_XARRAY_ALLOC(ft260_uart_ports);
+static DEFINE_MUTEX(ft260_uart_ports_lock);
 
-static struct ft260_device *ft260_dev_by_index(int index)
+static int ft260_get_uart_settings(struct hid_device *hdev,
+				   struct ft260_get_uart_settings_report *cfg)
 {
-	struct ft260_device *port;
+	int ret;
+	int len = sizeof(struct ft260_get_uart_settings_report);
+
+	ret = ft260_hid_feature_report_get(hdev, FT260_UART_SETTINGS,
+					   (u8 *)cfg, len);
+	if (ret < 0) {
+		hid_err(hdev, "failed to retrieve uart settings\n");
+		return ret;
+	}
+	return 0;
+}
 
-	list_for_each_entry(port, &ft260_uart_device_list, device_list) {
-		if (index == port->index)
-			return port;
+static void ft260_uart_wakeup_workaraund_enable(struct ft260_device *port,
+						bool enable)
+{
+	if (port->power_saving_en) {
+		port->reschedule_work = enable;
+		ft260_dbg("%s wakeup workaround",
+			  enable ? "activate" : "deactivate");
 	}
-	return NULL;
 }
 
 static int ft260_uart_add_port(struct ft260_device *port)
 {
-	int index = 0, ret = 0;
-	struct ft260_device *dev;
+	u32 index;
+	int ret;
 
-	spin_lock_init(&port->write_lock);
-	if (kfifo_alloc(&port->xmit_fifo, FIFO_SIZE, GFP_KERNEL))
-		return -ENOMEM;
+	ret = tty_port_alloc_xmit_buf(&port->port);
+	if (ret)
+		return ret;
 
-	mutex_lock(&ft260_uart_list_lock);
-	list_for_each_entry(dev, &ft260_uart_device_list, device_list) {
-		if (dev->index != index)
-			break;
-		index++;
+	ret = xa_alloc(&ft260_uart_ports, &index, port,
+		       XA_LIMIT(0, UART_COUNT_MAX - 1), GFP_KERNEL);
+	if (ret) {
+		if (ret == -EBUSY)
+			hid_err(port->hdev, "all %d tty indexes are in use\n",
+				UART_COUNT_MAX);
+		return ret;
 	}
 
 	port->index = index;
-	list_add_tail(&port->device_list, &ft260_uart_device_list);
-	mutex_unlock(&ft260_uart_list_lock);
-
-	return ret;
+	return 0;
 }
 
 static void ft260_uart_port_put(struct ft260_device *port)
@@ -1148,31 +1193,45 @@ static void ft260_uart_port_put(struct ft260_device *port)
 
 static void ft260_uart_port_remove(struct ft260_device *port)
 {
-	timer_delete_sync(&port->wakeup_timer);
+	/*
+	 * Before the hangup: an open that has not set port->tty yet
+	 * cannot be hung up, so its activate must see the flag.
+	 */
+	mutex_lock(&port->lock);
+	port->removed = true;
+	mutex_unlock(&port->lock);
 
-	mutex_lock(&ft260_uart_list_lock);
-	list_del(&port->device_list);
-	mutex_unlock(&ft260_uart_list_lock);
+	/*
+	 * Shut down, not delete: a tty call before the hangup below
+	 * must not re-arm the timer.
+	 */
+	timer_shutdown_sync(&port->wakeup_timer);
+	cancel_work_sync(&port->wakeup_work);
 
 	tty_port_tty_vhangup(&port->port);
 
-	spin_lock(&port->write_lock);
-	kfifo_free(&port->xmit_fifo);
-	spin_unlock(&port->write_lock);
+	/* Disable, not cancel: a racing write must not queue it again */
+	disable_work_sync(&port->tx_work);
 }
 
-static struct ft260_device *ft260_uart_port_get(unsigned int index)
+static struct ft260_device *ft260_uart_port_get(int index)
 {
 	struct ft260_device *port;
+	bool removed;
 
 	if (index >= UART_COUNT_MAX)
 		return NULL;
 
-	mutex_lock(&ft260_uart_list_lock);
-	port = ft260_dev_by_index(index);
-	if (port)
-		tty_port_get(&port->port);
-	mutex_unlock(&ft260_uart_list_lock);
+	mutex_lock(&ft260_uart_ports_lock);
+	port = xa_load(&ft260_uart_ports, index);
+	if (port) {
+		mutex_lock(&port->lock);
+		removed = port->removed;
+		mutex_unlock(&port->lock);
+		if (removed || !tty_port_get(&port->port))
+			port = NULL;
+	}
+	mutex_unlock(&ft260_uart_ports_lock);
 
 	return port;
 }
@@ -1204,64 +1263,59 @@ static void ft260_uart_hangup(struct tty_struct *tty)
 static int ft260_uart_transmit_chars(struct ft260_device *port)
 {
 	struct hid_device *hdev = port->hdev;
-	struct kfifo *xmit = &port->xmit_fifo;
 	struct tty_struct *tty;
 	struct ft260_uart_write_request_report *rep;
-	int len, data_len, ret = 0;
+	unsigned long flags;
+	int len, ret = 0;
 
 	tty = tty_port_tty_get(&port->port);
+	if (!tty)
+		return -EINVAL;
 
-	data_len = kfifo_len(xmit);
-	if (!tty || !data_len) {
-		ret = -EINVAL;
-		goto tty_out;
-	}
-
-	rep = (struct ft260_uart_write_request_report *)port->write_buf;
-
-	do {
-		len = min(data_len, FT260_WR_DATA_MAX);
+	rep = (struct ft260_uart_write_request_report *)port->uart_wr_buf;
 
+	while ((len = kfifo_out_spinlocked(&port->port.xmit_fifo, rep->data,
+					   FT260_WR_UART_DATA_MAX,
+					   &port->xmit_fifo_lock)) > 0) {
 		rep->report = FT260_UART_DATA_REPORT_ID(len);
 		rep->length = len;
 
-		len = kfifo_out_locked(xmit, rep->data, len, &port->write_lock);
-
-		ret = ft260_hid_output_report(hdev, (u8 *)rep, len + sizeof(*rep));
+		ret = ft260_hid_output_report(hdev, (u8 *)rep, len + 2);
 		if (ret < 0) {
-			hid_err(hdev, "Failed to start transfer, ret %d\n", ret);
-			goto tty_out;
+			/* Nothing sends the rest, and tcdrain() waits */
+			spin_lock_irqsave(&port->xmit_fifo_lock, flags);
+			kfifo_reset(&port->port.xmit_fifo);
+			spin_unlock_irqrestore(&port->xmit_fifo_lock, flags);
+			break;
 		}
 
-		data_len -= len;
 		port->icount.tx += len;
-	} while (data_len > 0);
-
-	len = kfifo_len(xmit);
-	if ((FIFO_SIZE - len) > TTY_WAKEUP_WATERMARK)
-		tty_wakeup(tty);
-
-	ret = 0;
+	}
 
-tty_out:
+	tty_wakeup(tty);
 	tty_kref_put(tty);
-	return ret;
+	return ret < 0 ? ret : 0;
 }
 
-static int ft260_uart_receive_chars(struct ft260_device *port,
-				    u8 *data, u8 length)
+static void ft260_uart_tx_work(struct work_struct *work)
 {
-	struct hid_device *hdev = port->hdev;
-	int ret = 0;
+	struct ft260_device *port =
+		container_of(work, struct ft260_device, tx_work);
+	int ret;
 
-	if (length > FT260_RD_DATA_MAX) {
-		hid_err(hdev, "Received too much data (%d)\n", length);
-		return -EBADR;
-	}
+	ret = ft260_uart_transmit_chars(port);
+	if (ret < 0)
+		ft260_dbg("failed to transmit %d\n", ret);
+}
+
+static int ft260_uart_receive_chars(struct ft260_device *port, u8 *data, u8 length)
+{
+	int ret;
 
 	ret = tty_insert_flip_string(&port->port, data, length);
 	if (ret != length)
-		hid_err(hdev, "%d char not inserted to flip buffer\n", length - ret);
+		ft260_dbg("%d char not inserted to flip buf\n", length - ret);
+
 	port->icount.rx += ret;
 
 	if (ret)
@@ -1271,18 +1325,16 @@ static int ft260_uart_receive_chars(struct ft260_device *port,
 }
 
 static ssize_t ft260_uart_write(struct tty_struct *tty, const u8 *buf,
-				 size_t count)
+				 size_t cnt)
 {
 	struct ft260_device *port = tty->driver_data;
-	struct hid_device *hdev = port->hdev;
-	int len, ret;
+	ssize_t len;
 
-	len = kfifo_in_locked(&port->xmit_fifo, buf, count, &port->write_lock);
-	ft260_dbg("count: %zu, len: %d", count, len);
+	len = kfifo_in_spinlocked(&port->port.xmit_fifo, buf, cnt,
+				  &port->xmit_fifo_lock);
+	ft260_dbg("count: %zu, len: %zd", cnt, len);
 
-	ret = ft260_uart_transmit_chars(port);
-	if (ret < 0)
-		hid_dbg(hdev, "Failed to transmit chars: %d\n", ret);
+	schedule_work(&port->tx_work);
 
 	return len;
 }
@@ -1290,15 +1342,39 @@ static ssize_t ft260_uart_write(struct tty_struct *tty, const u8 *buf,
 static unsigned int ft260_uart_write_room(struct tty_struct *tty)
 {
 	struct ft260_device *port = tty->driver_data;
+	unsigned long flags;
+	unsigned int room;
+
+	spin_lock_irqsave(&port->xmit_fifo_lock, flags);
+	room = kfifo_avail(&port->port.xmit_fifo);
+	spin_unlock_irqrestore(&port->xmit_fifo_lock, flags);
 
-	return FIFO_SIZE - kfifo_len(&port->xmit_fifo);
+	return room;
 }
 
 static unsigned int ft260_uart_chars_in_buffer(struct tty_struct *tty)
 {
 	struct ft260_device *port = tty->driver_data;
+	unsigned long flags;
+	unsigned int len;
 
-	return kfifo_len(&port->xmit_fifo);
+	spin_lock_irqsave(&port->xmit_fifo_lock, flags);
+	len = kfifo_len(&port->port.xmit_fifo);
+	spin_unlock_irqrestore(&port->xmit_fifo_lock, flags);
+
+	return len;
+}
+
+static void ft260_uart_flush_buffer(struct tty_struct *tty)
+{
+	struct ft260_device *port = tty->driver_data;
+	unsigned long flags;
+
+	spin_lock_irqsave(&port->xmit_fifo_lock, flags);
+	kfifo_reset(&port->port.xmit_fifo);
+	spin_unlock_irqrestore(&port->xmit_fifo_lock, flags);
+
+	tty_wakeup(tty);
 }
 
 static int ft260_uart_change_speed(struct ft260_device *port,
@@ -1307,9 +1383,16 @@ static int ft260_uart_change_speed(struct ft260_device *port,
 {
 	struct hid_device *hdev = port->hdev;
 	unsigned int baud;
-	struct ft260_configure_uart_request req;
+	struct ft260_configure_uart_request_report req;
+	bool wakeup_workaraund = false;
 	int ret;
 
+	mutex_lock(&port->lock);
+	if (port->removed) {
+		mutex_unlock(&port->lock);
+		return -ENODEV;
+	}
+
 	memset(&req, 0, sizeof(req));
 
 	req.report = FT260_SYSTEM_SETTINGS;
@@ -1321,7 +1404,7 @@ static int ft260_uart_change_speed(struct ft260_device *port,
 		break;
 	case CS5:
 	case CS6:
-		hid_err(hdev, "Invalid data bit size, setting to default (8 bit)\n");
+		hid_err(hdev, "invalid data bit size, setting a default\n");
 		req.data_bit = FT260_UART_CFG_DATA_BITS_8;
 		termios->c_cflag &= ~CSIZE;
 		termios->c_cflag |= CS8;
@@ -1346,13 +1429,21 @@ static int ft260_uart_change_speed(struct ft260_device *port,
 	if (baud == 0 || baud < FT260_UART_CFG_BAUD_MIN || baud > FT260_UART_CFG_BAUD_MAX) {
 		struct tty_struct *tty = tty_port_tty_get(&port->port);
 
-		hid_err(hdev, "Invalid baud rate %d\n", baud);
+		hid_err(hdev, "invalid baud rate %d\n", baud);
 		baud = 9600;
 		if (tty) {
 			tty_encode_baud_rate(tty, baud, baud);
 			tty_kref_put(tty);
 		}
 	}
+	if (baud > FT260_UART_EN_PW_SAVE_BAUD)
+		wakeup_workaraund = true;
+
+	ft260_uart_wakeup_workaraund_enable(port, wakeup_workaraund);
+	if (port->reschedule_work)
+		mod_timer(&port->wakeup_timer, jiffies +
+			  msecs_to_jiffies(FT260_WAKEUP_NEEDED_AFTER_MS));
+
 	put_unaligned_le32(baud, &req.baudrate);
 
 	if (termios->c_cflag & CRTSCTS)
@@ -1360,7 +1451,7 @@ static int ft260_uart_change_speed(struct ft260_device *port,
 	else
 		req.flow_ctrl = FT260_UART_CFG_FLOW_CTRL_OFF;
 
-	ft260_dbg("Configured termios: flow control: %d, baudrate: %d, ",
+	ft260_dbg("configured termios: flow control: %d, baudrate: %d, ",
 		  req.flow_ctrl, baud);
 	ft260_dbg("data_bit: %d, parity: %d, stop_bit: %d, breaking: %d\n",
 		  req.data_bit, req.parity,
@@ -1371,8 +1462,9 @@ static int ft260_uart_change_speed(struct ft260_device *port,
 
 	ret = ft260_hid_feature_report_set(hdev, (u8 *)&req, sizeof(req));
 	if (ret < 0)
-		hid_err(hdev, "ft260_hid_feature_report_set failed: %d\n", ret);
+		hid_err(hdev, "failed to change termios: %d\n", ret);
 
+	mutex_unlock(&port->lock);
 	return ret;
 }
 
@@ -1403,7 +1495,7 @@ static int ft260_uart_install(struct tty_driver *driver, struct tty_struct *tty)
 	if (!port)
 		return -ENODEV;
 
-	ret = tty_standard_install(driver, tty);
+	ret = tty_port_install(&port->port, driver, tty);
 	if (ret) {
 		ft260_uart_port_put(port);
 		return ret;
@@ -1425,44 +1517,36 @@ static int ft260_uart_proc_show(struct seq_file *m, void *v)
 {
 	int i;
 
-	seq_printf(m, "ft260 info:1.0 driver%s%s revision:%s\n",
-			"", "", "");
+	seq_printf(m, "ft260 info:1.0 driver%s%s revision:%s\n", "", "", "");
+
 	for (i = 0; i < UART_COUNT_MAX; i++) {
 		struct ft260_device *port = ft260_uart_port_get(i);
 
-		if (port) {
-			seq_printf(m, "%d: uart:FT260", i);
-			if (capable(CAP_SYS_ADMIN)) {
-				seq_printf(m, " tx:%d rx:%d",
-						port->icount.tx, port->icount.rx);
-				if (port->icount.frame)
-					seq_printf(m, " fe:%d",
-							port->icount.frame);
-				if (port->icount.parity)
-					seq_printf(m, " pe:%d",
-							port->icount.parity);
-				if (port->icount.brk)
-					seq_printf(m, " brk:%d",
-							port->icount.brk);
-				if (port->icount.overrun)
-					seq_printf(m, " oe:%d",
-							port->icount.overrun);
-				if (port->icount.cts)
-					seq_printf(m, " cts:%d",
-							port->icount.cts);
-				if (port->icount.dsr)
-					seq_printf(m, " dsr:%d",
-							port->icount.dsr);
-				if (port->icount.rng)
-					seq_printf(m, " rng:%d",
-							port->icount.rng);
-				if (port->icount.dcd)
-					seq_printf(m, " dcd:%d",
-							port->icount.dcd);
-			}
-			ft260_uart_port_put(port);
-			seq_putc(m, '\n');
+		if (!port)
+			continue;
+
+		seq_printf(m, "%d: uart:FT260", i);
+		if (capable(CAP_SYS_ADMIN)) {
+			seq_printf(m, " tx:%d rx:%d", port->icount.tx, port->icount.rx);
+			if (port->icount.frame)
+				seq_printf(m, " fe:%d", port->icount.frame);
+			if (port->icount.parity)
+				seq_printf(m, " pe:%d", port->icount.parity);
+			if (port->icount.brk)
+				seq_printf(m, " brk:%d", port->icount.brk);
+			if (port->icount.overrun)
+				seq_printf(m, " oe:%d", port->icount.overrun);
+			if (port->icount.cts)
+				seq_printf(m, " cts:%d", port->icount.cts);
+			if (port->icount.dsr)
+				seq_printf(m, " dsr:%d", port->icount.dsr);
+			if (port->icount.rng)
+				seq_printf(m, " rng:%d", port->icount.rng);
+			if (port->icount.dcd)
+				seq_printf(m, " dcd:%d", port->icount.dcd);
 		}
+		ft260_uart_port_put(port);
+		seq_putc(m, '\n');
 	}
 	return 0;
 }
@@ -1473,6 +1557,7 @@ static const struct tty_operations ft260_uart_ops = {
 	.write			= ft260_uart_write,
 	.write_room		= ft260_uart_write_room,
 	.chars_in_buffer	= ft260_uart_chars_in_buffer,
+	.flush_buffer		= ft260_uart_flush_buffer,
 	.set_termios		= ft260_uart_set_termios,
 	.hangup			= ft260_uart_hangup,
 	.install		= ft260_uart_install,
@@ -1481,15 +1566,16 @@ static const struct tty_operations ft260_uart_ops = {
 	.get_icount		= ft260_uart_get_icount,
 };
 
-/* The FT260 has a "power saving mode" that causes the device to switch
+/*
+ * The FT260 has a "power saving mode" that causes the device to switch
  * to a 30 kHz oscillator if there's no activity for 5 seconds.
- * Unfortunately this mode can only be disabled by reprogramming
+ * Unfortunately, this mode can only be disabled by reprogramming
  * internal fuses, which requires an additional programming voltage.
  *
- * One effect of this mode is to cause data loss on a fast UART that
- * transmits after being idle for longer than 5 seconds. We work around
- * this by sending a dummy report at least once per 4 seconds if the
- * UART is in use.
+ * One effect of this mode is to cause data loss on an Rx line at baud
+ * rates higher than 4800 after being idle for longer than 5 seconds.
+ * We work around this by sending a dummy report at least once per 4.8
+ * seconds if the UART is in use.
  */
 static void ft260_uart_start_wakeup(struct timer_list *t)
 {
@@ -1503,54 +1589,80 @@ static void ft260_uart_start_wakeup(struct timer_list *t)
 	}
 }
 
-static void ft260_uart_do_wakeup(struct work_struct *work)
+static void ft260_uart_wakeup(struct ft260_device *dev)
 {
-	struct ft260_device *dev =
-		container_of(work, struct ft260_device, wakeup_work);
-	struct ft260_get_chip_version_report version;
+	struct ft260_get_chip_version_report ver;
 	int ret;
 
 	if (dev->reschedule_work) {
 		ret = ft260_hid_feature_report_get(dev->hdev, FT260_CHIP_VERSION,
-					  (u8 *)&version, sizeof(version));
+						   (u8 *)&ver, sizeof(ver));
 		if (ret < 0)
-			hid_err(dev->hdev,
-				"%s: failed to start transfer, ret %d\n",
-				__func__, ret);
+			hid_err(dev->hdev, "%s: failed with %d\n", __func__, ret);
 	}
 }
 
-static void ft260_uart_shutdown(struct tty_port *tport)
+static void ft260_uart_do_wakeup(struct work_struct *work)
 {
-	struct ft260_device *port =
-		container_of(tport, struct ft260_device, port);
+	struct ft260_device *dev =
+		container_of(work, struct ft260_device, wakeup_work);
 
-	port->reschedule_work = false;
+	ft260_uart_wakeup(dev);
 }
 
-static int ft260_uart_activate(struct tty_port *tport, struct tty_struct *tty)
+static void ft260_uart_port_shutdown(struct tty_port *tport)
 {
 	struct ft260_device *port =
 		container_of(tport, struct ft260_device, port);
 
-	/*
-	 * Set the TTY IO error marker - we will only clear this
-	 * once we have successfully opened the port.
-	 */
+	ft260_uart_wakeup_workaraund_enable(port, false);
+}
+
+static int ft260_uart_port_activate(struct tty_port *tport, struct tty_struct *tty)
+{
+	int ret;
+	int baudrate;
+	struct ft260_get_uart_settings_report cfg;
+	struct ft260_device *port = container_of(tport, struct ft260_device, port);
+	unsigned long flags;
+
+	mutex_lock(&port->lock);
+	if (port->removed) {
+		mutex_unlock(&port->lock);
+		return -ENODEV;
+	}
+
 	set_bit(TTY_IO_ERROR, &tty->flags);
 
-	spin_lock(&port->write_lock);
-	kfifo_reset(&port->xmit_fifo);
-	spin_unlock(&port->write_lock);
+	spin_lock_irqsave(&port->xmit_fifo_lock, flags);
+	kfifo_reset(&port->port.xmit_fifo);
+	spin_unlock_irqrestore(&port->xmit_fifo_lock, flags);
 
-	ft260_uart_change_speed(port, &tty->termios, NULL);
 	clear_bit(TTY_IO_ERROR, &tty->flags);
 
-	if (port->reschedule_work) {
+	/*
+	 * The port setting may remain intact after session termination.
+	 * Then, when reopening the port without configuring the port
+	 * setting, we need to retrieve the baud rate from the device to
+	 * reactivate the wakeup workaround if needed.
+	 */
+	ret = ft260_get_uart_settings(port->hdev, &cfg);
+	if (ret) {
+		mutex_unlock(&port->lock);
+		return ret;
+	}
+
+	baudrate = get_unaligned_le32(&cfg.baudrate);
+	ft260_uart_wakeup_workaraund_enable(port,
+					    baudrate > FT260_UART_EN_PW_SAVE_BAUD);
+
+	ft260_dbg("configured baudrate = %d", baudrate);
+
+	if (port->reschedule_work)
 		mod_timer(&port->wakeup_timer, jiffies +
 			  msecs_to_jiffies(FT260_WAKEUP_NEEDED_AFTER_MS));
-	}
 
+	mutex_unlock(&port->lock);
 	return 0;
 }
 
@@ -1559,12 +1671,23 @@ static void ft260_uart_port_destroy(struct tty_port *tport)
 	struct ft260_device *port =
 		container_of(tport, struct ft260_device, port);
 
+	/*
+	 * Free the index only here: the old tty stays in the driver's
+	 * ttys[] table until its last close, and an open of a new port
+	 * with the same index would find it.
+	 */
+	if (port->index != FT260_UART_INDEX_INVALID) {
+		mutex_lock(&ft260_uart_ports_lock);
+		xa_erase(&ft260_uart_ports, port->index);
+		mutex_unlock(&ft260_uart_ports_lock);
+	}
+
 	kfree(port);
 }
 
 static const struct tty_port_operations ft260_uart_port_ops = {
-	.shutdown = ft260_uart_shutdown,
-	.activate = ft260_uart_activate,
+	.shutdown = ft260_uart_port_shutdown,
+	.activate = ft260_uart_port_activate,
 	.destruct = ft260_uart_port_destroy,
 };
 
@@ -1613,38 +1736,23 @@ static int ft260_i2c_probe(struct hid_device *hdev, struct ft260_device *dev)
 
 static int ft260_uart_probe(struct hid_device *hdev, struct ft260_device *dev)
 {
-	struct ft260_configure_uart_request req;
+	struct ft260_configure_uart_request_report req;
 	int ret;
 	struct device *devt;
 
 	INIT_WORK(&dev->wakeup_work, ft260_uart_do_wakeup);
-	// FIXME: Do I need that if I have cancel_work_sync?
-	// FIXME: are all kfifo access secured by lock? with irq or not?
-	dev->reschedule_work = false;
+	INIT_WORK(&dev->tx_work, ft260_uart_tx_work);
+	spin_lock_init(&dev->xmit_fifo_lock);
+	ft260_uart_wakeup_workaraund_enable(dev, true);
 	/* Work not started at this point */
 	timer_setup(&dev->wakeup_timer, ft260_uart_start_wakeup, 0);
 
 	tty_port_init(&dev->port);
 	dev->port.ops = &ft260_uart_port_ops;
+	/* The destructor frees the index only if ft260_uart_add_port() set it */
+	dev->index = FT260_UART_INDEX_INVALID;
 
-	ret = ft260_uart_add_port(dev);
-	if (ret) {
-		hid_err(hdev, "failed to add port\n");
-		goto err_port;
-	}
-	devt = tty_port_register_device_attr(&dev->port,
-					     ft260_tty_driver,
-					     dev->index, &hdev->dev,
-					     dev, NULL);
-	if (IS_ERR(devt)) {
-		hid_err(hdev, "failed to register tty port\n");
-		ret = PTR_ERR(devt);
-		goto err_register_tty;
-	}
-	hid_info(hdev, "Registering device /dev/%s%d\n",
-		ft260_tty_driver->name, dev->index);
-
-	/* Send Feature Report to Configure FT260 as UART 9600-8-N-1 */
+	/* Configure UART to 9600n8 */
 	req.report	= FT260_SYSTEM_SETTINGS;
 	req.request	= FT260_SET_UART_CONFIG;
 	req.flow_ctrl	= FT260_UART_CFG_FLOW_CTRL_NONE;
@@ -1656,18 +1764,32 @@ static int ft260_uart_probe(struct hid_device *hdev, struct ft260_device *dev)
 
 	ret = ft260_hid_feature_report_set(hdev, (u8 *)&req, sizeof(req));
 	if (ret < 0) {
-		hid_err(hdev, "ft260_hid_feature_report_set failed: %d\n",
-			ret);
+		hid_err(hdev, "failed to configure uart: %d\n", ret);
+		goto err_hid_report;
+	}
+
+	ret = ft260_uart_add_port(dev);
+	if (ret) {
+		hid_err(hdev, "failed to add port\n");
 		goto err_hid_report;
 	}
 
+	devt = tty_port_register_device_attr(&dev->port,
+					     ft260_tty_driver,
+					     dev->index, &hdev->dev,
+					     dev, NULL);
+	if (IS_ERR(devt)) {
+		hid_err(hdev, "failed to register tty port\n");
+		ret = PTR_ERR(devt);
+		goto err_hid_report;
+	}
+	hid_info(hdev, "registering device /dev/%s%d\n",
+		ft260_tty_driver->name, dev->index);
+
 	return 0;
 
 err_hid_report:
-	tty_port_unregister_device(&dev->port, ft260_tty_driver, dev->index);
-err_register_tty:
 	ft260_uart_port_remove(dev);
-err_port:
 	timer_delete_sync(&dev->wakeup_timer);
 	return ret;
 }
@@ -1680,9 +1802,9 @@ static int ft260_probe(struct hid_device *hdev, const struct hid_device_id *id)
 
 	if (!hid_is_usb(hdev))
 		return -EINVAL;
-
-	/* We cannot used devm_kzalloc here, because port has to survive until
-	 * destroy function call
+	/*
+	 * We cannot use devm_kzalloc here because the port has to survive
+	 * until destroy function call.
 	 */
 	dev = kzalloc_obj(*dev, GFP_KERNEL);
 	if (!dev) {
@@ -1730,7 +1852,7 @@ static int ft260_probe(struct hid_device *hdev, const struct hid_device_id *id)
 	hid_set_drvdata(hdev, dev);
 	dev->hdev = hdev;
 
-	if (!dev->ft260_is_serial) {
+	if (dev->iface_type == FT260_IFACE_I2C) {
 		ret = ft260_i2c_probe(hdev, dev);
 		if (ret)
 			goto err_hid_close;
@@ -1765,9 +1887,7 @@ static void ft260_remove(struct hid_device *hdev)
 	if (!dev)
 		return;
 
-	if (dev->ft260_is_serial) {
-		timer_delete_sync(&dev->wakeup_timer);
-		cancel_work_sync(&dev->wakeup_work);
+	if (dev->iface_type == FT260_IFACE_UART) {
 		tty_port_unregister_device(&dev->port, ft260_tty_driver,
 					   dev->index);
 		ft260_uart_port_remove(dev);
@@ -1779,7 +1899,7 @@ static void ft260_remove(struct hid_device *hdev)
 	hid_hw_close(hdev);
 	hid_hw_stop(hdev);
 
-	if (dev->ft260_is_serial)
+	if (dev->iface_type == FT260_IFACE_UART)
 		ft260_uart_port_put(dev);
 	else
 		kfree(dev);
@@ -1797,6 +1917,13 @@ static int ft260_raw_event(struct hid_device *hdev, struct hid_report *report,
 		return -1;
 	}
 
+	if (xfer->report != FT260_UART_INTERRUPT_STATUS &&
+	    xfer->length > size - offsetof(struct ft260_input_report, data)) {
+		hid_err(hdev, "report %#02x: length %d exceeds HID report size\n",
+			xfer->report, xfer->length);
+		return -1;
+	}
+
 	if (xfer->report >= FT260_I2C_REPORT_MIN &&
 	    xfer->report <= FT260_I2C_REPORT_MAX) {
 		bool complete_read;
@@ -1804,13 +1931,6 @@ static int ft260_raw_event(struct hid_device *hdev, struct hid_report *report,
 		ft260_dbg("i2c resp: rep %#02x len %d size %d\n",
 			  xfer->report, xfer->length, size);
 
-		if (xfer->length > size -
-		    offsetof(struct ft260_input_report, data)) {
-			hid_err(hdev, "report %#02x: length %d exceeds HID report size\n",
-				xfer->report, xfer->length);
-			return -1;
-		}
-
 		/*
 		 * Hold read_lock so a timed-out ft260_i2c_read() cannot
 		 * clear read_buf between the NULL check and the memcpy.
@@ -1837,12 +1957,12 @@ static int ft260_raw_event(struct hid_device *hdev, struct hid_report *report,
 
 		return 0;
 
-	} else if (xfer->length > FT260_RD_DATA_MAX) {
-		hid_err(hdev, "received data too long (%d)\n", xfer->length);
-		return -EBADR;
-	} else if (xfer->report >= FT260_UART_REPORT_MIN &&
+	} else if (dev->iface_type == FT260_IFACE_UART &&
+		   xfer->report >= FT260_UART_REPORT_MIN &&
 		   xfer->report <= FT260_UART_REPORT_MAX) {
 		return ft260_uart_receive_chars(dev, xfer->data, xfer->length);
+	} else if (xfer->report == FT260_UART_INTERRUPT_STATUS) {
+		return 0;
 	}
 	hid_err(hdev, "unhandled report %#02x\n", xfer->report);
 
@@ -1862,10 +1982,10 @@ static int __init ft260_driver_init(void)
 	int ret;
 
 	ft260_tty_driver = tty_alloc_driver(UART_COUNT_MAX,
-		TTY_DRIVER_REAL_RAW | TTY_DRIVER_DYNAMIC_DEV);
+		TTY_DRIVER_REAL_RAW | TTY_DRIVER_DYNAMIC_DEV |
+		TTY_DRIVER_RESET_SAVED_TERMIOS);
 	if (IS_ERR(ft260_tty_driver)) {
-		pr_err("tty_alloc_driver failed: %d\n",
-			(int)PTR_ERR(ft260_tty_driver));
+		pr_err("tty_alloc_driver failed: %ld\n", PTR_ERR(ft260_tty_driver));
 		return PTR_ERR(ft260_tty_driver);
 	}
 
@@ -1887,7 +2007,7 @@ static int __init ft260_driver_init(void)
 		goto err_reg_driver;
 	}
 
-	ret = hid_register_driver(&(ft260_driver));
+	ret = hid_register_driver(&ft260_driver);
 	if (ret) {
 		pr_err("hid_register_driver failed: %d\n", ret);
 		goto err_reg_hid;
@@ -1905,9 +2025,10 @@ static int __init ft260_driver_init(void)
 
 static void __exit ft260_driver_exit(void)
 {
-	hid_unregister_driver(&(ft260_driver));
+	hid_unregister_driver(&ft260_driver);
 	tty_unregister_driver(ft260_tty_driver);
 	tty_driver_kref_put(ft260_tty_driver);
+	xa_destroy(&ft260_uart_ports);
 }
 
 module_init(ft260_driver_init);
-- 
2.43.0

