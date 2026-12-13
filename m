Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797134920;
	b=BLhaIQlv9it11lD4mzhfX/IVIlD2urwAWhKKU/WPZKt8eK1jmb1ZjSXVNeLxS7g+5aI1
	 IWQgAEsKhR5/whGSzNMcUSitVw6yVjAOJyEONU0pmlbDNe/0kjHZos/bjPLhHJi1h7lFr
	 3nIWeLVRm1Uiz/UDXaNNEiWorchQJqQ+D4WYi/LQIvU2VDhRUiBPZOMu0RJxWTrz+BqKZ
	 8IBE0su9yq/dYJCYA8e3YOvE9Fgtsd+Vuv4Gf4OqwowXS4iIRKmATKS1DU1ozUDgwj/1M
	 PkPNQ4MdGd5kspZsxV7b2qhoj16qQqXROr5OZVpLqjkTXTCh19qksoMzNTfszqoJZ3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797134920;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=kXFcMv2Pmiu0pKUjwG4WtdGmFMoZyWIJtyQXmPEMsfI=;
	b=bhzTbBA5PgRpMWzNjQs0zSHs2hvqlqbdmf2HkUGAjs+sKjau9IorAdCnpVylOeJavOo0
	 bwOFRk03yt+/bOkPv2/vwb95bcVHnhTZCKJRk2ZvCcU3rZ4rVdQ9eKQRRUEhjlNZjIR+i
	 dzVl1fcDtGmzDWvIE9bnIBWk6TUDadxv+Q4UiKOSyo8CBh2P8BQiUjfg0JdVw5mtAsscM
	 wB+pynVmLhMQHgryc9O53qdjawIaN2WK0DleR/miAPy3oShKoRS6S8DrzU+CEMFAsnl9r
	 WMUlF+KkffuKoIaZJcFiALfTSkHSD9U2D7SilzCO0gFQUQmB0xv+c209Fv5ZMeQR8ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=msh.ge;
	spf=pass smtp.mailfrom=msh.ge;
	dkim=pass header.d=msh.ge header.i=@msh.ge header.a=rsa-sha256 header.s=protonmail3 header.b=UsiOn9kA;
	arc=none smtp.remote-ip=109.224.244.20
Received: from mail-24420.protonmail.ch (mail-24420.protonmail.ch [109.224.244.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C907606A330
	for <linux-input@vger.kernel.org>; Sun, 13 Dec 2026 04:08:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C907606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=msh.ge
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=msh.ge
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=msh.ge header.i=@msh.ge header.a=rsa-sha256 header.s=protonmail3 header.b=UsiOn9kA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=msh.ge;
	s=protonmail3; t=1797134917; x=1797394117;
	bh=kXFcMv2Pmiu0pKUjwG4WtdGmFMoZyWIJtyQXmPEMsfI=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=UsiOn9kAprKqnGVechxlM7alDlG3Inlpj0RT8rZe+XihvQKVX5sJd9aw5zkLfYQhT
	 lu1ElBV/BEJARdjs9ALgX6kAJOMuuja1/dkiIFZbFSlzlt0FxKjdSp5hzd862zd8qg
	 YGOjyTbHz54YSngcw7KXcNpukWTPdzHGEHVg1RPbM8kV6i4lQWINEnb79nttdBwKGl
	 pXESRjiJpO56rLuLKWpFyVq8If0JYxpOjVsNw7U52++DbncvMU9obKyq32ilgSHQH4
	 I7dT1sqJTLB4XoLZB2Qzho3wJcQsYWJYNp0krWWOCNp1QMhZGvJmD1C/Mq9o6FHkBT
	 71zTW5ZNapGqg==
Date: Sun, 13 Dec 2026 04:08:30 +0000
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
From: Mirian Shilakadze <mirian@msh.ge>
Cc: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, Denis Benato <denis.benato@linux.dev>, Dmitry Torokhov <dmitry.torokhov@gmail.com>, "Derek J. Clark" <derekjohn.clark@gmail.com>, Adolfo Rodrigues <adolfotregosa@gmail.com>, Wankey Cheng <chengwq@flydigi.com>, Mirian Shilakadze <mirian@msh.ge>
Subject: [PATCH 1/2] HID: flydigi: add driver for Apex 5
Message-ID: <20261213040946.80995-2-mirian@msh.ge>
In-Reply-To: <20261213040946.80995-1-mirian@msh.ge>
References: <20261213040946.80995-1-mirian@msh.ge>
Feedback-ID: 170041685:user:proton
X-Pm-Message-ID: 35596a2969ce191f3ce41fb09d2aff82f4f33c38
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Flydigi Apex 5 is a gaming controller that connects over a 2.4 GHz USB
dongle, a USB cable or Bluetooth. This driver supports the USB connections
(dongle and cable). Over Bluetooth the controller presents itself as a
different device (Microsoft 045e:02e0). Over USB, its gamepad input is
handled by xpad, but battery status is only available through a vendor
HID interface.

The controller has 3 USB interfaces:

- interface 0: an XInput gamepad interface, handled by xpad.
- interface 1: HID interface with keyboard and mouse collections, used
  for keyboard/mouse emulation.
- interface 2: the vendor HID interface.

The vendor HID has two top-level collections. The driver only uses the
one with usage page 0xffa0. It carries a simple request/reply protocol.
The request form is 5a a5, command, length, payload and 8-bit checksum.
The reply form is 5a a5, command, packet count, packet index and payload.
Apex 5 replies carry no checksum.

The info command (0x01) requests the controller's state. Byte 11 of its
reply holds the battery status in the high nibble and the level in the
low nibble. The level range depends on the protocol generation of the
firmware: 0-5 on the old generation, 0-10 on the new one. The version
command (0x07) tells them apart. The new generation replies with a
single packet, the old one does not know the command and echoes the
request back. The Apex 5 (firmware 7.0.4.5) echoes it.

Add a driver that binds to the Apex 5 and registers a power supply for
it. Send 0x07 every 1.5 sec until the generation is known, then request
the info right away. Repeat it every 1.5 sec while the capacity reads 0,
and every 30 sec otherwise. Parse the replies in raw_event and ignore
all other frames. Do not acquire the device or change any setting, so
Steam/SDL keep working over hidraw and through xpad. Pass the
keyboard/mouse interface through unchanged, as hid-generic does.

The protocol details used here were captured with usbmon while the
vendor's configuration app was running in a VM and checked against
SDL's Flydigi support and the vendor's web configuration tool. The
battery level range per protocol generation was confirmed by a Flydigi
engineer.

Suggested-by: Adolfo Rodrigues <adolfotregosa@gmail.com>
Signed-off-by: Mirian Shilakadze <mirian@msh.ge>
---
 MAINTAINERS               |   6 +
 drivers/hid/Kconfig       |  12 +
 drivers/hid/Makefile      |   1 +
 drivers/hid/hid-flydigi.c | 553 ++++++++++++++++++++++++++++++++++++++
 drivers/hid/hid-ids.h     |   3 +
 5 files changed, 575 insertions(+)
 create mode 100644 drivers/hid/hid-flydigi.c

diff --git a/MAINTAINERS b/MAINTAINERS
index a5b2219bf..e511bb0bd 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -11872,6 +11872,12 @@ F:=09include/uapi/linux/hid*
 F:=09samples/hid/
 F:=09tools/testing/selftests/hid/
=20
+HID FLYDIGI DRIVER
+M:=09Mirian Shilakadze <mirian@msh.ge>
+L:=09linux-input@vger.kernel.org
+S:=09Maintained
+F:=09drivers/hid/hid-flydigi.c
+
 HID HP DRIVER
 M:=09Sofia Schneider <sofia@schn.dev>
 L:=09linux-input@vger.kernel.org
diff --git a/drivers/hid/Kconfig b/drivers/hid/Kconfig
index 51d313681..7a70624a3 100644
--- a/drivers/hid/Kconfig
+++ b/drivers/hid/Kconfig
@@ -385,6 +385,18 @@ config HID_EZKEY
 =09help
 =09Support for Ezkey BTC 8193 keyboard.
=20
+config HID_FLYDIGI
+=09tristate "Flydigi gaming controller"
+=09depends on USB_HID
+=09select POWER_SUPPLY
+=09help
+=09  Provides battery support for Flydigi Apex 5 controllers over their
+=09  USB dongle or a USB cable. The battery is exposed as a power supply.
+=09  Gamepad input itself is handled by the xpad driver.
+
+=09  To compile this driver as a module, choose M here: the module
+=09  will be called hid-flydigi.
+
 config HID_FT260
 =09tristate "FTDI FT260 USB HID to I2C host support"
 =09depends on USB_HID && HIDRAW && I2C
diff --git a/drivers/hid/Makefile b/drivers/hid/Makefile
index 2257eb2ee..556bd599d 100644
--- a/drivers/hid/Makefile
+++ b/drivers/hid/Makefile
@@ -52,6 +52,7 @@ obj-$(CONFIG_HID_ELECOM)=09+=3D hid-elecom.o
 obj-$(CONFIG_HID_ELO)=09=09+=3D hid-elo.o
 obj-$(CONFIG_HID_EVISION)=09+=3D hid-evision.o
 obj-$(CONFIG_HID_EZKEY)=09=09+=3D hid-ezkey.o
+obj-$(CONFIG_HID_FLYDIGI)=09+=3D hid-flydigi.o
 obj-$(CONFIG_HID_FT260)=09=09+=3D hid-ft260.o
 obj-$(CONFIG_HID_GEMBIRD)=09+=3D hid-gembird.o
 obj-$(CONFIG_HID_GFRM)=09=09+=3D hid-gfrm.o
diff --git a/drivers/hid/hid-flydigi.c b/drivers/hid/hid-flydigi.c
new file mode 100644
index 000000000..687170ff4
--- /dev/null
+++ b/drivers/hid/hid-flydigi.c
@@ -0,0 +1,553 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/*
+ * HID driver for Flydigi gaming controllers.
+ *
+ * Copyright (c) 2026 Mirian Shilakadze <mirian@msh.ge>
+ */
+
+#include <linux/bitfield.h>
+#include <linux/bits.h>
+#include <linux/bug.h>
+#include <linux/device.h>
+#include <linux/hid.h>
+#include <linux/jiffies.h>
+#include <linux/module.h>
+#include <linux/power_supply.h>
+#include <linux/slab.h>
+#include <linux/spinlock.h>
+#include <linux/string.h>
+#include <linux/workqueue.h>
+
+#include "hid-ids.h"
+
+#define FLYDIGI_HID_USAGE_PAGE=090xffa00000
+
+#define FLYDIGI_MAGIC1=090x5a
+#define FLYDIGI_MAGIC2=090xa5
+
+/*
+ * Battery status and level are in the battery byte of the info reply,
+ * high nibble is status, low nibble is level.
+ */
+#define FLYDIGI_BATTERY_LEVEL=09GENMASK(3, 0)
+#define FLYDIGI_BATTERY_STATUS=09GENMASK(7, 4)
+
+#define FLYDIGI_BATTERY_MAX_LEVEL_OLD_PROTO=095
+#define FLYDIGI_BATTERY_MAX_LEVEL_NEW_PROTO=0910
+
+#define FLYDIGI_LONG_REQ_INTERVAL_MS=0930000
+#define FLYDIGI_SHORT_REQ_INTERVAL_MS=091500
+
+#define FLYDIGI_REQ_HDR_SIZE=09=094
+#define FLYDIGI_REQ_FRAME_BUF_SIZE=0932
+#define FLYDIGI_REQ_MAX_PAYLOAD_SIZE=09\
+=09(FLYDIGI_REQ_FRAME_BUF_SIZE - (FLYDIGI_REQ_HDR_SIZE + 1))
+
+#define FLYDIGI_REPLY_HDR_SIZE=095
+
+#define FLYDIGI_CMD_INFO=090x01
+#define FLYDIGI_CMD_VERSION=090x07
+
+struct flydigi_drvdata {
+=09struct hid_device *hdev;
+=09/*
+=09 * Protects battery_capacity, battery_status, battery_present and
+=09 * battery_max_level.
+=09 */
+=09spinlock_t lock;
+
+=09struct hid_report *report_in, *report_out;
+
+=09struct power_supply_desc battery_desc;
+=09struct power_supply *battery;
+=09u8 battery_capacity;
+=09u8 battery_max_level;
+=09bool battery_present;
+=09int battery_status;
+
+=09struct delayed_work work;
+};
+
+static u8 flydigi_calc_checksum(const u8 *data, size_t len)
+{
+=09u8 result =3D 0;
+=09size_t i;
+
+=09for (i =3D 0; i < len; i++)
+=09=09result +=3D data[i];
+
+=09return result;
+}
+
+static int flydigi_send_report(struct flydigi_drvdata *drvdata, const u8 *=
frame,
+=09=09=09       size_t frame_len)
+{
+=09struct hid_report *report_out =3D drvdata->report_out;
+=09u32 report_len =3D hid_report_len(report_out);
+=09u8 *buf;
+=09int ret;
+
+=09/*
+=09 * hid_report_len does not count the report id slot for
+=09 * unnumbered reports.
+=09 */
+=09if (report_out->id =3D=3D 0)
+=09=09report_len++;
+
+=09if (frame_len >=3D report_len)
+=09=09return -EINVAL;
+
+=09buf =3D hid_alloc_report_buf(report_out, GFP_KERNEL);
+=09if (!buf)
+=09=09return -ENOMEM;
+
+=09buf[0] =3D report_out->id;
+=09memcpy(&buf[1], frame, frame_len);
+
+=09ret =3D hid_hw_output_report(drvdata->hdev, buf, report_len);
+=09kfree(buf);
+
+=09if (ret < 0)
+=09=09return ret;
+=09if ((u32)ret !=3D report_len)
+=09=09return -EIO;
+
+=09return 0;
+}
+
+/*
+ * Frame of the requests this driver sends:
+ *
+ * Offset | Meaning
+ * -------+---------------------------------------------
+ *  0     | FLYDIGI_MAGIC1
+ *  1     | FLYDIGI_MAGIC2
+ *  2     | Command of the request, one of FLYDIGI_CMD_*
+ *  3     | Length: p + 2 (the length of the body)
+ *  4     | Payload, p bytes, may be empty (p =3D 0)
+ *  4 + p | Checksum: 8-bit sum of the body
+ *
+ *  body   =3D the command, length and payload
+ *  header =3D bytes 0-3
+ *
+ * The rest of the report is zero.
+ */
+static int flydigi_send_cmd(struct flydigi_drvdata *drvdata, u8 cmd,
+=09=09=09    const u8 *payload, size_t payload_len)
+{
+=09u8 frame[FLYDIGI_REQ_FRAME_BUF_SIZE] =3D {};
+=09size_t frame_len;
+=09size_t body_len;
+
+=09if (WARN_ON_ONCE(payload_len > FLYDIGI_REQ_MAX_PAYLOAD_SIZE))
+=09=09return -EINVAL;
+
+=09body_len =3D payload_len + 2;
+
+=09frame[0] =3D FLYDIGI_MAGIC1;
+=09frame[1] =3D FLYDIGI_MAGIC2;
+=09frame[2] =3D cmd;
+=09frame[3] =3D body_len;
+=09frame_len =3D FLYDIGI_REQ_HDR_SIZE;
+
+=09if (payload_len > 0) {
+=09=09memcpy(&frame[frame_len], payload, payload_len);
+=09=09frame_len +=3D payload_len;
+=09}
+
+=09frame[frame_len] =3D flydigi_calc_checksum(&frame[2], body_len);
+=09frame_len++;
+
+=09return flydigi_send_report(drvdata, frame, frame_len);
+}
+
+static bool flydigi_is_single_packet(const u8 *frame)
+{
+=09return frame[3] =3D=3D 1 && frame[4] =3D=3D 0;
+}
+
+static void flydigi_handle_info_reply(struct flydigi_drvdata *drvdata,
+=09=09=09=09      const u8 *frame, int frame_len)
+{
+=09u8 battery, battery_level, battery_max_level, battery_capacity;
+=09int battery_status;
+=09unsigned long flags;
+=09bool changed;
+
+=09/* Info reply fits in one packet. */
+=09if (!flydigi_is_single_packet(frame))
+=09=09return;
+
+=09/* Battery status and level are in byte 11. */
+=09if (frame_len <=3D 11)
+=09=09return;
+=09battery =3D frame[11];
+
+=09spin_lock_irqsave(&drvdata->lock, flags);
+=09battery_max_level =3D drvdata->battery_max_level;
+=09spin_unlock_irqrestore(&drvdata->lock, flags);
+=09if (!battery_max_level)
+=09=09return;
+
+=09battery_level =3D FIELD_GET(FLYDIGI_BATTERY_LEVEL, battery);
+=09if (battery_level > battery_max_level) {
+=09=09hid_warn_once(drvdata->hdev,
+=09=09=09      "unexpected battery level %u (max %u), ignoring reply\n",
+=09=09=09      battery_level, battery_max_level);
+=09=09return;
+=09}
+=09battery_capacity =3D battery_level * 100 / battery_max_level;
+
+=09switch (FIELD_GET(FLYDIGI_BATTERY_STATUS, battery)) {
+=09case 0:
+=09=09battery_status =3D POWER_SUPPLY_STATUS_DISCHARGING;
+=09=09break;
+=09case 1:
+=09=09battery_status =3D POWER_SUPPLY_STATUS_CHARGING;
+=09=09break;
+=09case 2:
+=09=09battery_status =3D POWER_SUPPLY_STATUS_FULL;
+=09=09battery_capacity =3D 100;
+=09=09break;
+=09default:
+=09=09battery_status =3D POWER_SUPPLY_STATUS_UNKNOWN;
+=09=09break;
+=09}
+
+=09spin_lock_irqsave(&drvdata->lock, flags);
+=09changed =3D !drvdata->battery_present ||
+=09=09  drvdata->battery_capacity !=3D battery_capacity ||
+=09=09  drvdata->battery_status !=3D battery_status;
+=09drvdata->battery_capacity =3D battery_capacity;
+=09drvdata->battery_status =3D battery_status;
+=09drvdata->battery_present =3D true;
+=09spin_unlock_irqrestore(&drvdata->lock, flags);
+
+=09/*
+=09 * drvdata->battery is set before hid_device_io_start(), so it is alway=
s
+=09 * set here.
+=09 */
+=09if (changed) {
+=09=09power_supply_changed(drvdata->battery);
+=09=09hid_dbg(drvdata->hdev, "battery: status=3D%d capacity=3D%u\n",
+=09=09=09battery_status, battery_capacity);
+=09}
+}
+
+static bool flydigi_is_version_echo(const u8 *frame)
+{
+=09return frame[3] =3D=3D 2 &&
+=09       frame[4] =3D=3D flydigi_calc_checksum(&frame[2], 2);
+}
+
+static void flydigi_handle_version_reply(struct flydigi_drvdata *drvdata,
+=09=09=09=09=09 const u8 *frame)
+{
+=09unsigned long flags;
+=09u8 battery_max_level;
+
+=09/*
+=09 * The old protocol echoes back the request. The new protocol replies
+=09 * with a single packet.
+=09 */
+=09if (flydigi_is_single_packet(frame))
+=09=09battery_max_level =3D FLYDIGI_BATTERY_MAX_LEVEL_NEW_PROTO;
+=09else if (flydigi_is_version_echo(frame))
+=09=09battery_max_level =3D FLYDIGI_BATTERY_MAX_LEVEL_OLD_PROTO;
+=09else
+=09=09return;
+
+=09spin_lock_irqsave(&drvdata->lock, flags);
+=09if (!drvdata->battery_max_level) {
+=09=09drvdata->battery_max_level =3D battery_max_level;
+=09=09mod_delayed_work(system_dfl_wq, &drvdata->work, 0);
+=09}
+=09spin_unlock_irqrestore(&drvdata->lock, flags);
+}
+
+/*
+ * Frame of the replies this driver parses:
+ *
+ * Offset | Meaning
+ * -------+-------------------------------------------------------------
+ *  0     | FLYDIGI_MAGIC1
+ *  1     | FLYDIGI_MAGIC2
+ *  2     | Command of the reply, normally the command of the request it
+ *        | answers
+ *  3     | Number of packets in the reply
+ *  4     | Index of the current packet, starting at 0
+ *  5-end | Payload, length depends on the command
+ *
+ *  header =3D bytes 0-4
+ *
+ * An unknown command is echoed back as the request frame. Depending on th=
e
+ * model, the last byte of the report can hold a checksum. The driver does
+ * not check it.
+ */
+static int flydigi_raw_event(struct hid_device *hdev, struct hid_report *r=
eport,
+=09=09=09     u8 *data, int size)
+{
+=09struct flydigi_drvdata *drvdata;
+=09const u8 *frame;
+=09int frame_len;
+
+=09drvdata =3D hid_get_drvdata(hdev);
+=09if (!drvdata)
+=09=09return 0;
+
+=09if (report !=3D drvdata->report_in)
+=09=09return 0;
+
+=09if (report->id > 0) {
+=09=09frame =3D &data[1];
+=09=09frame_len =3D size - 1;
+=09} else {
+=09=09frame =3D data;
+=09=09frame_len =3D size;
+=09}
+
+=09if (frame_len < FLYDIGI_REPLY_HDR_SIZE)
+=09=09return 0;
+=09if (frame[0] !=3D FLYDIGI_MAGIC1 || frame[1] !=3D FLYDIGI_MAGIC2)
+=09=09return 0;
+
+=09switch (frame[2]) {
+=09case FLYDIGI_CMD_INFO:
+=09=09flydigi_handle_info_reply(drvdata, frame, frame_len);
+=09=09break;
+=09case FLYDIGI_CMD_VERSION:
+=09=09flydigi_handle_version_reply(drvdata, frame);
+=09=09break;
+=09default:
+=09=09break;
+=09}
+
+=09return 0;
+}
+
+static struct hid_report *flydigi_find_report(struct hid_device *hdev,
+=09=09=09=09=09      enum hid_report_type report_type)
+{
+=09struct hid_report_enum *report_enum =3D &hdev->report_enum[report_type]=
;
+=09struct hid_report *report;
+
+=09list_for_each_entry(report, &report_enum->report_list, list) {
+=09=09unsigned int usage_page =3D report->application & HID_USAGE_PAGE;
+
+=09=09if (usage_page !=3D FLYDIGI_HID_USAGE_PAGE)
+=09=09=09continue;
+=09=09return report;
+=09}
+
+=09return NULL;
+}
+
+static int flydigi_battery_get_property(struct power_supply *psy,
+=09=09=09=09=09enum power_supply_property psp,
+=09=09=09=09=09union power_supply_propval *val)
+{
+=09struct flydigi_drvdata *drvdata =3D power_supply_get_drvdata(psy);
+=09unsigned long flags;
+=09int ret =3D 0;
+=09u8 battery_capacity;
+=09bool battery_present;
+=09int battery_status;
+
+=09spin_lock_irqsave(&drvdata->lock, flags);
+=09battery_capacity =3D drvdata->battery_capacity;
+=09battery_status =3D drvdata->battery_status;
+=09battery_present =3D drvdata->battery_present;
+=09spin_unlock_irqrestore(&drvdata->lock, flags);
+
+=09switch (psp) {
+=09case POWER_SUPPLY_PROP_SCOPE:
+=09=09val->intval =3D POWER_SUPPLY_SCOPE_DEVICE;
+=09=09break;
+=09case POWER_SUPPLY_PROP_STATUS:
+=09=09val->intval =3D battery_status;
+=09=09break;
+=09case POWER_SUPPLY_PROP_PRESENT:
+=09=09val->intval =3D battery_present;
+=09=09break;
+=09case POWER_SUPPLY_PROP_CAPACITY:
+=09=09val->intval =3D battery_capacity;
+=09=09break;
+=09case POWER_SUPPLY_PROP_MODEL_NAME:
+=09=09val->strval =3D drvdata->hdev->name;
+=09=09break;
+=09default:
+=09=09ret =3D -EINVAL;
+=09}
+
+=09return ret;
+}
+
+static const enum power_supply_property flydigi_battery_props[] =3D {
+=09POWER_SUPPLY_PROP_SCOPE,
+=09POWER_SUPPLY_PROP_STATUS,
+=09POWER_SUPPLY_PROP_PRESENT,
+=09POWER_SUPPLY_PROP_CAPACITY,
+=09POWER_SUPPLY_PROP_MODEL_NAME,
+};
+
+static int flydigi_register_battery(struct flydigi_drvdata *drvdata)
+{
+=09struct power_supply_config battery_cfg =3D { .drv_data =3D drvdata };
+=09char *name =3D devm_kasprintf(&drvdata->hdev->dev, GFP_KERNEL,
+=09=09=09=09    "flydigi-%s-battery",
+=09=09=09=09    dev_name(&drvdata->hdev->dev));
+=09int ret;
+
+=09if (!name)
+=09=09return -ENOMEM;
+
+=09drvdata->battery_desc.name =3D name;
+=09drvdata->battery_desc.type =3D POWER_SUPPLY_TYPE_BATTERY;
+=09drvdata->battery_desc.properties =3D flydigi_battery_props;
+=09drvdata->battery_desc.num_properties =3D ARRAY_SIZE(flydigi_battery_pro=
ps);
+=09drvdata->battery_desc.get_property =3D flydigi_battery_get_property;
+
+=09drvdata->battery =3D devm_power_supply_register(&drvdata->hdev->dev,
+=09=09=09=09=09=09      &drvdata->battery_desc,
+=09=09=09=09=09=09      &battery_cfg);
+=09if (IS_ERR(drvdata->battery)) {
+=09=09ret =3D PTR_ERR(drvdata->battery);
+=09=09hid_err(drvdata->hdev, "failed to register battery: %d\n", ret);
+=09=09drvdata->battery =3D NULL;
+=09=09return ret;
+=09}
+
+=09ret =3D power_supply_powers(drvdata->battery, &drvdata->hdev->dev);
+=09if (ret < 0)
+=09=09hid_warn(drvdata->hdev,
+=09=09=09 "failed to create battery powers link: %d\n", ret);
+
+=09return 0;
+}
+
+static void flydigi_request_work(struct work_struct *work)
+{
+=09struct flydigi_drvdata *drvdata =3D
+=09=09container_of(work, struct flydigi_drvdata, work.work);
+=09int ret;
+=09u8 battery_max_level, battery_capacity, cmd;
+=09unsigned long delay_ms, flags;
+
+=09spin_lock_irqsave(&drvdata->lock, flags);
+=09battery_max_level =3D drvdata->battery_max_level;
+=09battery_capacity =3D drvdata->battery_capacity;
+=09spin_unlock_irqrestore(&drvdata->lock, flags);
+
+=09cmd =3D battery_max_level ? FLYDIGI_CMD_INFO : FLYDIGI_CMD_VERSION;
+
+=09/*
+=09 * Ask again soon while the protocol generation is unknown or the
+=09 * capacity is 0.
+=09 */
+=09delay_ms =3D (!battery_capacity || !battery_max_level) ?
+=09=09FLYDIGI_SHORT_REQ_INTERVAL_MS :
+=09=09FLYDIGI_LONG_REQ_INTERVAL_MS;
+
+=09ret =3D flydigi_send_cmd(drvdata, cmd, NULL, 0);
+=09if (ret)
+=09=09hid_dbg(drvdata->hdev, "failed to send cmd 0x%02x: %d\n",
+=09=09=09cmd, ret);
+
+=09queue_delayed_work(system_dfl_wq, &drvdata->work,
+=09=09=09   msecs_to_jiffies(delay_ms));
+}
+
+static int flydigi_probe(struct hid_device *hdev,
+=09=09=09 const struct hid_device_id *id)
+{
+=09struct flydigi_drvdata *drvdata;
+=09struct hid_report *report_in, *report_out;
+=09int ret;
+
+=09/* Match hid-generic. */
+=09hdev->quirks |=3D HID_QUIRK_INPUT_PER_APP;
+
+=09ret =3D hid_parse(hdev);
+=09if (ret < 0) {
+=09=09hid_err(hdev, "parse failed: %d\n", ret);
+=09=09return ret;
+=09}
+
+=09report_in =3D flydigi_find_report(hdev, HID_INPUT_REPORT);
+=09report_out =3D flydigi_find_report(hdev, HID_OUTPUT_REPORT);
+=09if (!report_in || !report_out)
+=09=09return hid_hw_start(hdev, HID_CONNECT_DEFAULT);
+
+=09drvdata =3D devm_kzalloc(&hdev->dev, sizeof(*drvdata), GFP_KERNEL);
+=09if (!drvdata)
+=09=09return -ENOMEM;
+
+=09drvdata->hdev =3D hdev;
+=09drvdata->report_in =3D report_in;
+=09drvdata->report_out =3D report_out;
+=09drvdata->battery_status =3D POWER_SUPPLY_STATUS_UNKNOWN;
+=09spin_lock_init(&drvdata->lock);
+=09INIT_DELAYED_WORK(&drvdata->work, flydigi_request_work);
+
+=09hid_set_drvdata(hdev, drvdata);
+
+=09ret =3D hid_hw_start(hdev, HID_CONNECT_DEFAULT);
+=09if (ret < 0) {
+=09=09hid_err(hdev, "failed to hw start: %d\n", ret);
+=09=09return ret;
+=09}
+
+=09ret =3D hid_hw_open(hdev);
+=09if (ret < 0) {
+=09=09hid_err(hdev, "failed to hw open: %d\n", ret);
+=09=09goto err_stop;
+=09}
+
+=09ret =3D flydigi_register_battery(drvdata);
+=09if (ret < 0)
+=09=09goto err_close;
+
+=09hid_device_io_start(hdev);
+=09queue_delayed_work(system_dfl_wq, &drvdata->work, 0);
+
+=09return 0;
+err_close:
+=09hid_hw_close(hdev);
+err_stop:
+=09hid_hw_stop(hdev);
+=09return ret;
+}
+
+static void flydigi_remove(struct hid_device *hdev)
+{
+=09struct flydigi_drvdata *drvdata =3D hid_get_drvdata(hdev);
+
+=09if (!drvdata) {
+=09=09hid_hw_stop(hdev);
+=09=09return;
+=09}
+
+=09disable_delayed_work_sync(&drvdata->work);
+
+=09hid_hw_close(hdev);
+=09hid_hw_stop(hdev);
+}
+
+static const struct hid_device_id flydigi_devices[] =3D {
+=09{ HID_USB_DEVICE(USB_VENDOR_ID_FLYDIGI, USB_DEVICE_ID_FLYDIGI_APEX5) },
+=09{ }
+};
+MODULE_DEVICE_TABLE(hid, flydigi_devices);
+
+static struct hid_driver flydigi_driver =3D {
+=09.name =3D "flydigi",
+=09.id_table =3D flydigi_devices,
+=09.probe =3D flydigi_probe,
+=09.remove =3D flydigi_remove,
+=09.raw_event =3D flydigi_raw_event,
+};
+module_hid_driver(flydigi_driver);
+
+MODULE_AUTHOR("Mirian Shilakadze <mirian@msh.ge>");
+MODULE_DESCRIPTION("HID driver for Flydigi gaming controllers");
+MODULE_LICENSE("GPL");
diff --git a/drivers/hid/hid-ids.h b/drivers/hid/hid-ids.h
index f84166707..761a6bb6b 100644
--- a/drivers/hid/hid-ids.h
+++ b/drivers/hid/hid-ids.h
@@ -537,6 +537,9 @@
 #define USB_VENDOR_ID_FLATFROG=09=090x25b5
 #define USB_DEVICE_ID_MULTITOUCH_3200=090x0002
=20
+#define USB_VENDOR_ID_FLYDIGI=09=090x37d7
+#define USB_DEVICE_ID_FLYDIGI_APEX5=090x2501
+
 #define USB_VENDOR_ID_FUTABA            0x0547
 #define USB_DEVICE_ID_LED_DISPLAY       0x7000
=20
--=20
2.56.1


