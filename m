Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797702036;
	b=Z1Tz+MCXCS+hVORMy/8tzOrL1ZEGuabCsODJE5T17CZicEmesPrte0Ry89OcqYZL21yF
	 X7LPafJjVXl227Nkzvr49QGPKqUqeDjFfm/K4f+DTnA9Dy4YByvisjS4TL4n4QZfRo0jm
	 rViUlPcZ6TyL2DFF93wZkwhqfBcvbt8nUY/HQv+7KPHqQqtEQU2tZhsfpMleDYluFMsD2
	 VBP3qSnPpPq4r8FM6GJKP0fUZ8mSE/MwVebpmg2pWD+mMvsgwuId2dFAxhcecGfS6rTrM
	 FaDMavomMRMm72553swE5whQTQmPph+FsVRWOYc3hnlzHkqH/JVBZXA389rNbTfsDzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797702036;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4qKUPcgcqV5JA4veMthrG82XmfUSF7Q21UE/ie1U2oQ=;
	b=XTDGpswoKCzsll+GejL07CX6X88iQ67VymdHn3TVeZ9bJGxWzAyWdp3D0gAMzLbLizUo
	 SO/teH4JgbwurDv/7lYfdB94NpvXOgvkN8zUtwiZuP+724tqpkF7bRp6Sn1wQYLNjJc3r
	 rSm6tTw+93d0nt7J7vrqHgWVTkR7AQKWg3k6i4AIB4wFEYerLBJJpRBGicnr8Z5uhgCxV
	 07nu8qnBjuhwOisOlvYCsRP2H5OHgXnbuLEa+njuitLtu8qdVKzJC9KMqR5nHoghesOEH
	 RtT7guRHCQFG3Er0T3NEMMSgsD1C8PuxwEzcCDFd+3xl66QrnRSjhpiBckLbfhQoBtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EX7CAXTL;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0472606A339
	for <linux-input@vger.kernel.org>; Sat, 19 Dec 2026 17:40:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0472606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EX7CAXTL
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ec69f21c42so1993417f8f.2
        for <linux-input@vger.kernel.org>; Sat, 19 Dec 2026 09:40:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797702033; x=1798306833; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4qKUPcgcqV5JA4veMthrG82XmfUSF7Q21UE/ie1U2oQ=;
        b=EX7CAXTLNvz/H8HT5j/uQgu8q3uf5OGyna4ErXcumVADCNmdzh5U034TzWNeduuXR/
         9hNCzHn0TI6jaWMpycTDWa1V9CuJX13XDKjNGSy4fl1VfbJaAkzM7GrW6wFT4YfROMtC
         1TREzKBn8bVUWYzjA5h5kCCvNFQOqlM4GJTJo90wZQ201NJVRjrx8E5xqkujc3e9uS8D
         bA5krHJrx7q3SX4oTbICsN3t7Q16qW3jdio/NYvHTY5/BWu70ZdYpaU304BBS5/8mYsV
         EDtK1BHTiSjJJL4l4onjIBu4COne9s8DTyragZAPWpzQuDCUM7ejGKbwO2r/Ole9sl4P
         GGbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797702033; x=1798306833;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4qKUPcgcqV5JA4veMthrG82XmfUSF7Q21UE/ie1U2oQ=;
        b=XFK3n8PNyj3Z0yCClYtNulOnlFaDm49YCtmbxYH/8waPnJe5gSHaDEmulaqKRTivIe
         66Z/6JfLQkk30yYBb58VN7pmcWt0I7Qe7H3kY5wkoIVEEWJt98VnChbfWEZTlcxbHjFR
         tQ+6LC0tNQIhKDuWvLYTsYmEPKFFJIHhosua1BlbvDBtB2YtaRtVI1JuuNWGCkNL2lwh
         8H7ZmOfBnJn6NL1wl1dLT93RBKftYuAPkKceF1TPywKllh3G0sFrzEr1D5K09rqoq8RY
         tv7pxZyI6dxifzaeHFVmnytuAXxnnfdJV5zqARRvbvwey9r5HdUPnlZEEYKKl5jUlsGY
         wHMQ==
X-Forwarded-Encrypted: i=1; AL+hErGQQfoJTHOrI6ujhod1WE8MFvcdePuRvR1jZMdSJnvPgdiSXd7awSfbwXvjPen1M7yoGDsGod44BWYHZA==@vger.kernel.org
X-Gm-Message-State: AB4q+uH3lGCWwaswIEOjOkKqs28tr3DNVi5x3WRrrg6DAXcWP9Qz0WTq
	fltLkbTcK09SINkmEZJ1aNuBB12MA8MVCtiNa4uBXXl19tHVIZA3E6vZ
X-Gm-Gg: AZFdTZfqDmNJEXxPcmMYdMiRMEiBDW36H5o0sw6NhqAtnK+94j+PtLa6RhoqYtdeKIZ
	kOWUetJNfFSojOKWOWmoULwSLxm0E3YQsR7iRw81h2Xe7LfFOlNJd7KcBu2IUxBUSqLFyVRuP/4
	eHOA2uYO50e5+nKFSA5TCu07ZVec/nsuby4PUvflsXLp9xYVy7DaZwEzZ8z/Ds60Dursi3v/+Z8
	+0s4diDlmk8GzysW2IW02KLmmpRE75to6c64wnFfG0/6IfSQhk23qH5UruumKGAK0Nw2tIvRETc
	7EII4eA0ahKm4U3qt7GR9c+qu1Oh3VhbvfamC90mh+DHemeTwAGuJSbpo/lLSdrq7iWEQ8AIRLY
	vMk8fSxU8MhV7yCy7j5+jZCDi9OnqF4VBJrLAh4gbVnY2M+65ggxF+bbPzUffzDYBbZXL+JVdbF
	gZyUb7y+gA9SbA6/ZF3SA4WJOyZwqPoh3bsLHYZiEqPMDjTU3U7QALBAl67L26nC90GnHaNFa/a
	jg3kJUEYQ4kCsHkzAZ/Pd2NpPY/5qSrzo7xFchPNp7lchBUsCL4Pj0Ffhl6mDjpOjCjvDN4pa+O
	nvJV65GXVBuDNgCvoXFosL0OvaRB90kVQpyaOGIpINW4c+UYuFZscjUJUJFbuv8huGcnnUWz1zK
	v8mPu7aeUbzp3uDBO79wyuL8+4cy9y5PXrFG3/LK1j3qy6N4=
X-Received: by 2002:a05:6000:430c:b0:4ed:43d3:56e6 with SMTP id ffacd0b85a97d-4eee19e03cbmr3621468f8f.29.1797702032997;
        Sat, 19 Dec 2026 09:40:32 -0800 (PST)
Received: from bazzite.cable.virginm.net (cpc158825-hari22-2-0-cust258.20-2.cable.virginm.net. [86.18.133.3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee141a31dsm5092326f8f.29.2026.12.19.09.40.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 09:40:32 -0800 (PST)
From: David Melikidze <mezigore@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: Mario Limonciello <superm1@kernel.org>,
	linux-input@vger.kernel.org,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3] HID: acer-ec: Add Acer Predator Atlas 8 EC driver
Date: Sat, 19 Dec 2026 17:40:30 +0000
Message-ID: <20261219174030.240582-1-mezigore@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The Acer Predator Atlas 8 handheld (PA08-I51) has an embedded controller
connected as an I2C HID device (ACPI 1025174B). Acer's Windows software
selects the firmware performance modes (Turbo, Balanced, Quiet) through
vendor feature report 0xa0: the host sets the report with a request and
gets it back with the reply. Each mode makes the firmware program its own
CPU package power limits.

Add a HID driver that exposes these modes as a platform profile with the
choices quiet, balanced and performance. low-power is accepted as a
hidden choice, so the legacy platform_profile interface still offers it
next to the Intel SoC power slider, whose choices are low-power, balanced
and performance. The firmware's manual mode, used only by the Windows
software, is reported as custom.

The EC's input devices and hidraw stay as they are with hid-generic; the
EC also answers other queries over the same report, such as its
temperature and fan speed sensors.

Tested on a PA08-I51 (BIOS V1.05): the driver binds with the EC's input
devices (keyboard, radio control) and hidraw as with hid-generic; each
profile reaches the EC and reads back, and the firmware sets PL1/PL2 to
30/45 W (quiet), 35/65 W (balanced) and 40/65 W (performance); low-power
set through the legacy interface reads back as low-power for both
handlers and is kept across s2idle; unbinding hands the device back to
hid-generic.

This patch was prepared with an LLM coding assistant (opencode with
Claude Opus 5.5 and Claude Sonnet 5.5); I reviewed it and tested it on
the device.

Signed-off-by: David Melikidze <mezigore@gmail.com>
---
Changes in v3:
- Forget a requested hidden choice (low-power) when the EC is found in a
  different mode, and compare it under the lock. In v2, low-power came
  back after the mode had been changed outside the driver (over hidraw)
  and then returned to quiet. The EC does not report outside changes, so
  this only helps when the profile is read while the mode differs.
  (Sashiko)
- Based on next-20261218, where it is built and linked. Tested on the
  device with the same source built for 7.3.9: quiet, balanced and
  performance set EC modes 2, 1 and 0 and read back, with PL1/PL2 of
  30/45, 35/65 and 40/65 W; after legacy low-power, an outside change to
  balanced and back to quiet reports quiet (v2 reported low-power).

Changes in v2:
- Select PLATFORM_PROFILE instead of ACPI_PLATFORM_PROFILE and drop the
  ACPI dependency: the symbol is renamed by "platform profile: Extract
  the core from ACPI" (pm tree, in linux-next), and the driver uses no
  ACPI API. (Sashiko)
- Start the device like hid-generic (HID_QUIRK_INPUT_PER_APP,
  HID_CONNECT_DEFAULT). v1 connected only hidraw, which dropped the EC's
  input devices (a keyboard and a radio control device) while the driver
  was bound, and failed to bind without hidraw. (Sashiko, for the hidraw
  part)
- Drop re-selecting the mode on probe. The reason given in v1 was wrong:
  the fans stayed idle on my unit because its EC was in a stuck state.
  After an EC reset the firmware's automatic fan control works normally
  after boot without any mode being selected. Without it the driver keeps
  no EC state, so there is nothing to restore after resume or
  hibernation. (Sashiko)
- Check that a reply belongs to its request: the reply to a set command
  has 0xff at byte 5, the reply to a get command has the mode there. In
  testing the EC always replied at once, also with no delay between the
  request and reading the reply, so stale replies were not seen. (Sashiko)
- Do not sleep after the last failed retry. (Sashiko)

v2: https://lore.kernel.org/r/20261212205307.35307-1-mezigore@gmail.com
v1: https://lore.kernel.org/r/20261212152702.12135-1-mezigore@gmail.com

 MAINTAINERS               |   6 +
 drivers/hid/Kconfig       |  11 ++
 drivers/hid/Makefile      |   1 +
 drivers/hid/hid-acer-ec.c | 281 ++++++++++++++++++++++++++++++++++++++
 drivers/hid/hid-ids.h     |   3 +
 5 files changed, 302 insertions(+)
 create mode 100644 drivers/hid/hid-acer-ec.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 006c0f8075..f79230b0e5 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -288,6 +288,12 @@ S:	Maintained
 W:	http://piie.net/?section=acerhdf
 F:	drivers/platform/x86/acerhdf.c
 
+ACER PREDATOR ATLAS 8 EC DRIVER
+M:	David Melikidze <mezigore@gmail.com>
+L:	linux-input@vger.kernel.org
+S:	Maintained
+F:	drivers/hid/hid-acer-ec.c
+
 ACER WMI LAPTOP EXTRAS
 M:	"Lee, Chun-Yi" <jlee@suse.com>
 L:	platform-driver-x86@vger.kernel.org
diff --git a/drivers/hid/Kconfig b/drivers/hid/Kconfig
index 7c4c47afba..f804127faf 100644
--- a/drivers/hid/Kconfig
+++ b/drivers/hid/Kconfig
@@ -122,6 +122,17 @@ config HID_ACCUTOUCH
 
 	  Say Y here if you have a Accutouch 2216 touch controller.
 
+config HID_ACER_EC
+	tristate "Acer Predator Atlas 8 embedded controller"
+	select PLATFORM_PROFILE
+	help
+	  Support for the embedded controller of the Acer Predator Atlas 8
+	  handheld, connected as an I2C HID device. It exposes the firmware's
+	  performance modes as a platform profile.
+
+	  To compile this driver as a module, choose M here: the module will
+	  be called hid-acer-ec.
+
 config HID_ACRUX
 	tristate "ACRUX game controller support"
 	help
diff --git a/drivers/hid/Makefile b/drivers/hid/Makefile
index 895919dcbc..e80776d249 100644
--- a/drivers/hid/Makefile
+++ b/drivers/hid/Makefile
@@ -26,6 +26,7 @@ hid-wiimote-$(CONFIG_DEBUG_FS)	+= hid-wiimote-debug.o
 
 obj-$(CONFIG_HID_A4TECH)	+= hid-a4tech.o
 obj-$(CONFIG_HID_ACCUTOUCH)	+= hid-accutouch.o
+obj-$(CONFIG_HID_ACER_EC)	+= hid-acer-ec.o
 obj-$(CONFIG_HID_ALPS)		+= hid-alps.o
 obj-$(CONFIG_HID_ACRUX)		+= hid-axff.o
 obj-$(CONFIG_HID_APPLE)		+= hid-apple.o
diff --git a/drivers/hid/hid-acer-ec.c b/drivers/hid/hid-acer-ec.c
new file mode 100644
index 0000000000..f1e625ee37
--- /dev/null
+++ b/drivers/hid/hid-acer-ec.c
@@ -0,0 +1,281 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/*
+ * HID driver for the embedded controller of the Acer Predator Atlas 8
+ *
+ * The EC is an I2C HID device that takes commands through feature report 0xa0:
+ * the host sets the report with a request and gets it back with the reply.
+ * This driver exposes the firmware's performance modes as a platform profile.
+ *
+ * Copyright (c) 2026 David Melikidze <mezigore@gmail.com>
+ */
+
+#include <linux/cleanup.h>
+#include <linux/delay.h>
+#include <linux/device.h>
+#include <linux/hid.h>
+#include <linux/module.h>
+#include <linux/mutex.h>
+#include <linux/platform_profile.h>
+#include <linux/slab.h>
+
+#include "hid-ids.h"
+
+#define ACER_EC_REPORT_ID	0xa0
+#define ACER_EC_REPORT_SIZE	65
+#define ACER_EC_REQUEST		0xa0
+#define ACER_EC_REPLY		0xe0
+#define ACER_EC_RETRIES		3
+
+#define ACER_EC_CMD_MODE	0x01
+#define ACER_EC_MODE_SET	0x01
+#define ACER_EC_MODE_GET	0x02
+
+enum acer_ec_mode {
+	ACER_EC_MODE_TURBO	= 0,
+	ACER_EC_MODE_BALANCED	= 1,
+	ACER_EC_MODE_QUIET	= 2,
+	ACER_EC_MODE_MANUAL	= 3,
+};
+
+struct acer_ec {
+	struct hid_device *hdev;
+	struct device *ppdev;
+	struct mutex lock;	/* serialises request/reply pairs */
+	u8 *buf;
+	enum platform_profile_option profile;	/* last profile requested */
+};
+
+/*
+ * Request: <id> 00 a0 <cmd> <args...>, reply: <id> 00 e0 <cmd> 00 <data...>.
+ * Unused reply bytes read 0xff, so the reply to a set command has 0xff at
+ * byte 5 and the reply to a get command has data there. Check that the reply
+ * belongs to the request and retry if it does not.
+ */
+static int acer_ec_query(struct acer_ec *ec, const u8 *req, size_t len,
+			 bool data)
+{
+	bool has_data;
+	int ret, i;
+
+	lockdep_assert_held(&ec->lock);
+
+	for (i = 0; i < ACER_EC_RETRIES; i++) {
+		memset(ec->buf, 0, ACER_EC_REPORT_SIZE);
+		ec->buf[0] = ACER_EC_REPORT_ID;
+		ec->buf[2] = ACER_EC_REQUEST;
+		memcpy(&ec->buf[3], req, len);
+		ret = hid_hw_raw_request(ec->hdev, ACER_EC_REPORT_ID, ec->buf,
+					 ACER_EC_REPORT_SIZE, HID_FEATURE_REPORT,
+					 HID_REQ_SET_REPORT);
+		if (ret < 0)
+			return ret;
+
+		msleep(30);
+
+		memset(ec->buf, 0, ACER_EC_REPORT_SIZE);
+		ec->buf[0] = ACER_EC_REPORT_ID;
+		ret = hid_hw_raw_request(ec->hdev, ACER_EC_REPORT_ID, ec->buf,
+					 ACER_EC_REPORT_SIZE, HID_FEATURE_REPORT,
+					 HID_REQ_GET_REPORT);
+		if (ret < 0)
+			return ret;
+
+		has_data = ec->buf[5] != 0xff;
+		if (ret >= 6 && ec->buf[2] == ACER_EC_REPLY &&
+		    ec->buf[3] == req[0] && has_data == data)
+			return 0;
+
+		if (i + 1 < ACER_EC_RETRIES)
+			msleep(100);
+	}
+
+	return -EIO;
+}
+
+static int acer_ec_get_mode(struct acer_ec *ec, u8 *mode)
+{
+	static const u8 req[] = { ACER_EC_CMD_MODE, 0x00, ACER_EC_MODE_GET };
+	int ret;
+
+	ret = acer_ec_query(ec, req, sizeof(req), true);
+	if (ret)
+		return ret;
+
+	*mode = ec->buf[5];
+	return 0;
+}
+
+static int acer_ec_set_mode(struct acer_ec *ec, u8 mode)
+{
+	const u8 req[] = { ACER_EC_CMD_MODE, 0x00, ACER_EC_MODE_SET, mode };
+
+	return acer_ec_query(ec, req, sizeof(req), false);
+}
+
+static int acer_ec_profile_to_mode(enum platform_profile_option profile)
+{
+	switch (profile) {
+	case PLATFORM_PROFILE_LOW_POWER:
+	case PLATFORM_PROFILE_QUIET:
+		return ACER_EC_MODE_QUIET;
+	case PLATFORM_PROFILE_BALANCED:
+		return ACER_EC_MODE_BALANCED;
+	case PLATFORM_PROFILE_PERFORMANCE:
+		return ACER_EC_MODE_TURBO;
+	default:
+		return -EOPNOTSUPP;
+	}
+}
+
+static int acer_ec_profile_probe(void *drvdata, unsigned long *choices)
+{
+	set_bit(PLATFORM_PROFILE_QUIET, choices);
+	set_bit(PLATFORM_PROFILE_BALANCED, choices);
+	set_bit(PLATFORM_PROFILE_PERFORMANCE, choices);
+
+	return 0;
+}
+
+/* Keep "low-power" available when combined with the Intel SoC power slider */
+static int acer_ec_profile_hidden_choices(void *drvdata, unsigned long *choices)
+{
+	set_bit(PLATFORM_PROFILE_LOW_POWER, choices);
+
+	return 0;
+}
+
+static int acer_ec_profile_get(struct device *dev,
+			       enum platform_profile_option *profile)
+{
+	struct acer_ec *ec = dev_get_drvdata(dev);
+	u8 mode;
+	int ret;
+
+	scoped_guard(mutex, &ec->lock) {
+		ret = acer_ec_get_mode(ec, &mode);
+		if (ret)
+			return ret;
+
+		/* Report a hidden choice back as long as the EC is still in its mode */
+		if (acer_ec_profile_to_mode(ec->profile) == mode) {
+			*profile = ec->profile;
+			return 0;
+		}
+
+		/* The mode was changed outside the driver: forget the choice */
+		ec->profile = PLATFORM_PROFILE_LAST;
+	}
+
+	switch (mode) {
+	case ACER_EC_MODE_TURBO:
+		*profile = PLATFORM_PROFILE_PERFORMANCE;
+		break;
+	case ACER_EC_MODE_BALANCED:
+		*profile = PLATFORM_PROFILE_BALANCED;
+		break;
+	case ACER_EC_MODE_QUIET:
+		*profile = PLATFORM_PROFILE_QUIET;
+		break;
+	case ACER_EC_MODE_MANUAL:
+		*profile = PLATFORM_PROFILE_CUSTOM;
+		break;
+	default:
+		return -EIO;
+	}
+
+	return 0;
+}
+
+static int acer_ec_profile_set(struct device *dev,
+			       enum platform_profile_option profile)
+{
+	struct acer_ec *ec = dev_get_drvdata(dev);
+	int mode, ret;
+
+	mode = acer_ec_profile_to_mode(profile);
+	if (mode < 0)
+		return mode;
+
+	guard(mutex)(&ec->lock);
+	ret = acer_ec_set_mode(ec, mode);
+	if (ret)
+		return ret;
+
+	ec->profile = profile;
+	return 0;
+}
+
+static const struct platform_profile_ops acer_ec_profile_ops = {
+	.probe = acer_ec_profile_probe,
+	.hidden_choices = acer_ec_profile_hidden_choices,
+	.profile_get = acer_ec_profile_get,
+	.profile_set = acer_ec_profile_set,
+};
+
+static int acer_ec_probe(struct hid_device *hdev, const struct hid_device_id *id)
+{
+	struct acer_ec *ec;
+	int ret;
+
+	ec = devm_kzalloc(&hdev->dev, sizeof(*ec), GFP_KERNEL);
+	if (!ec)
+		return -ENOMEM;
+
+	ec->buf = devm_kzalloc(&hdev->dev, ACER_EC_REPORT_SIZE, GFP_KERNEL);
+	if (!ec->buf)
+		return -ENOMEM;
+
+	ret = devm_mutex_init(&hdev->dev, &ec->lock);
+	if (ret)
+		return ret;
+
+	ec->hdev = hdev;
+	ec->profile = PLATFORM_PROFILE_LAST;
+	hid_set_drvdata(hdev, ec);
+
+	/* Keep the EC's input devices as hid-generic creates them */
+	hdev->quirks |= HID_QUIRK_INPUT_PER_APP;
+
+	ret = hid_parse(hdev);
+	if (ret)
+		return ret;
+
+	ret = hid_hw_start(hdev, HID_CONNECT_DEFAULT);
+	if (ret)
+		return ret;
+
+	ec->ppdev = platform_profile_register(&hdev->dev, "acer-ec", ec,
+					      &acer_ec_profile_ops);
+	if (IS_ERR(ec->ppdev)) {
+		hid_hw_stop(hdev);
+		return PTR_ERR(ec->ppdev);
+	}
+
+	return 0;
+}
+
+static void acer_ec_remove(struct hid_device *hdev)
+{
+	struct acer_ec *ec = hid_get_drvdata(hdev);
+
+	platform_profile_remove(ec->ppdev);
+	hid_hw_stop(hdev);
+}
+
+static const struct hid_device_id acer_ec_devices[] = {
+	{ HID_I2C_DEVICE(I2C_VENDOR_ID_ACER, I2C_DEVICE_ID_ACER_ATLAS_8_EC) },
+	{ }
+};
+MODULE_DEVICE_TABLE(hid, acer_ec_devices);
+
+static struct hid_driver acer_ec_driver = {
+	.name = "acer-ec",
+	.id_table = acer_ec_devices,
+	.probe = acer_ec_probe,
+	.remove = acer_ec_remove,
+};
+module_hid_driver(acer_ec_driver);
+
+MODULE_AUTHOR("David Melikidze <mezigore@gmail.com>");
+MODULE_DESCRIPTION("HID driver for the Acer Predator Atlas 8 embedded controller");
+MODULE_LICENSE("GPL");
diff --git a/drivers/hid/hid-ids.h b/drivers/hid/hid-ids.h
index 2131f8922d..dfde8239cb 100644
--- a/drivers/hid/hid-ids.h
+++ b/drivers/hid/hid-ids.h
@@ -39,6 +39,9 @@
 #define USB_DEVICE_ID_ACECAD_FLAIR	0x0004
 #define USB_DEVICE_ID_ACECAD_302	0x0008
 
+#define I2C_VENDOR_ID_ACER		0x1025
+#define I2C_DEVICE_ID_ACER_ATLAS_8_EC	0x174b
+
 #define USB_VENDOR_ID_ACRUX		0x1a34
 
 #define USB_VENDOR_ID_ACTIONSTAR	0x2101
-- 
2.56.1

