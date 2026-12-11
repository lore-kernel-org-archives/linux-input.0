Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980665;
	b=r0FjAeYbS4g7VID8Vhke4av6YctdSG54kHU7A8R/2oTxeKL5uWjNWz/Nj2Jq2iji/NrB
	 LZcfvqP5y9ObWAYZ28DI5qHYgk9ctDr1RfdjzJHZ1q5p/SEQ+Tk+L+tXyrwTP9D0o4Xxg
	 XMYS8BhCYHmynjFribor4SApB2PvTP60AfN/hecB7ewoMIG3cuUPZjiY1HDJMxRERGvCv
	 VKRTMx+jwMAw9JmYIoOhtqK22BkJGVjn2SpflPG75P6/UGKqvdO+OrtaKtgo4rDKmpzpv
	 tOQvqH98L4nshWhdd36ANgKXLxulqEQHUgIwBQwMSbkH4bjHwiO3yUXod6oKRdqnmjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980665;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Debian-User;
	bh=CtMmkxBFkqxHcsuZgpCpyqG5Hqs4LmE5ipFSsXi50fQ=;
	b=T93iPAzoDA3sSdU8yMHw3ccq2Laik1Bns0q3IqBEmfUITO4b2a7EcQf1lE6QFFE1SHwP
	 Cnh2fqWD2uRSGkminSlT3KKJj3x+KuTq2SiRkWDYcn6mbSR9Ypp8jA+9vxAJxOg7HXRMY
	 /QLkZ+3Iker9nzmIqe3LLlcQemn8NIWQvsQqvWE3YEv8AI35ZzO89w2scEOPvGZ9m1iX9
	 wKNuSCyAn46g2jw0rSZz0VH3ALWXo0lDoN+kvyUUCkdA/7KooL3Ffn7hMAqtHvqy6OBDx
	 wStUiwGFYP2Xu64KCfc44zciWHs8Olc8TC6k2C+H4WKq7eEUhGxKXg+ic5093bxO9YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=F0qjoxf9;
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B886606A330;
	Fri, 11 Dec 2026 09:17:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B886606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=F0qjoxf9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=CtMmkxBFkqxHcsuZgpCpyqG5Hqs4LmE5ipFSsXi50fQ=; b=F0qjoxf97qDw0wEDtkYv4CMSus
	79aIsLRX788Vlz+V9mBMNXC+HBe23aSIEFGTmcemziTQB6Oea/LL2yDaHdvoXnHPY2DPa2tHf6Xaw
	rCvZqbePBovM4A1uSUhvX/qCC9+qROWx8kGAUvmdJArr+X+4QUzKwTcNKInHt/BkFcizICb00ujz5
	3p97FJ/8oO31nmQvqC4oDpq4FTuOjt0tgNHGaAhJpgX4S/WtjuM7fqi7a5P4fDqzLBdYhSsd05VUQ
	5tlhjmJNeT91u8QrRXWoDX/CHy9UWbz3zqOmHBIXcv4NvdIKi26/AxZuERFlhN+sgQLA7mcTYlgv+
	61eUpAow==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xbwl1-001DAp-14;
	Fri, 11 Dec 2026 09:17:39 +0000
From: Emfox Zhou <emfox@debian.org>
To: Even Xu <even.xu@intel.com>,
	Xinpeng Sun <xinpeng.sun@intel.com>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org
Subject: [PATCH v12 2/6] HID: intel-thc-hid: intel-ipts: Add the IPTS driver framework
Date: Fri, 11 Dec 2026 17:17:08 +0800
Message-ID: <20261211091726.724817-2-emfox@debian.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796968819.git.emfox@debian.org>
References: <cover.1796968819.git.emfox@debian.org>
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
X-Debian-User: emfox

Add the IPTS port driver: match the THC PCI functions, bring the port up
(select the SPI port, reset the controller, read its configuration block
over PIO, apply the SPI timing it reports, enable the touch engine) and
tear it down again, holding the controller in reset.

Signed-off-by: Emfox Zhou <emfox@debian.org>
---
 drivers/hid/intel-thc-hid/Kconfig             |  13 +
 drivers/hid/intel-thc-hid/Makefile            |   4 +
 .../intel-thc-hid/intel-ipts/ipts-protocol.c  | 226 ++++++++++++++++++
 .../intel-thc-hid/intel-ipts/ipts-protocol.h  | 101 ++++++++
 drivers/hid/intel-thc-hid/intel-ipts/ipts.h   |  49 ++++
 .../hid/intel-thc-hid/intel-ipts/pci-ipts.c   | 124 ++++++++++
 6 files changed, 517 insertions(+)
 create mode 100644 drivers/hid/intel-thc-hid/intel-ipts/ipts-protocol.c
 create mode 100644 drivers/hid/intel-thc-hid/intel-ipts/ipts-protocol.h
 create mode 100644 drivers/hid/intel-thc-hid/intel-ipts/ipts.h
 create mode 100644 drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c

diff --git a/drivers/hid/intel-thc-hid/Kconfig b/drivers/hid/intel-thc-hid/Kconfig
index 9d74e53b8..40e3ce198 100644
--- a/drivers/hid/intel-thc-hid/Kconfig
+++ b/drivers/hid/intel-thc-hid/Kconfig
@@ -40,4 +40,17 @@ config INTEL_QUICKI2C
 
 	  Say Y/M here if you want to support Intel QuickI2C. If unsure, say N.
 
+config INTEL_IPTS
+	tristate "Intel Touch Host Controller IPTS mode"
+	depends on INTEL_THC_HID
+	help
+	  Support for THC ports in IPTS mode. Instead of HIDSPI these ports
+	  drive the touch controller over plain SPI and carry its reports in a
+	  private framing. This driver brings such a port up and reads the
+	  controller's configuration block, which describes the report
+	  framing.
+
+	  Say Y/M here if you have an Intel touch controller that runs in IPTS
+	  mode. If unsure, say N.
+
 endmenu
diff --git a/drivers/hid/intel-thc-hid/Makefile b/drivers/hid/intel-thc-hid/Makefile
index f1182253b..a3d6f8b18 100644
--- a/drivers/hid/intel-thc-hid/Makefile
+++ b/drivers/hid/intel-thc-hid/Makefile
@@ -20,4 +20,8 @@ intel-quicki2c-objs += intel-quicki2c/pci-quicki2c.o
 intel-quicki2c-objs += intel-quicki2c/quicki2c-hid.o
 intel-quicki2c-objs += intel-quicki2c/quicki2c-protocol.o
 
+obj-$(CONFIG_INTEL_IPTS) += intel-ipts.o
+intel-ipts-objs += intel-ipts/pci-ipts.o
+intel-ipts-objs += intel-ipts/ipts-protocol.o
+
 ccflags-y += -I $(src)/intel-thc
diff --git a/drivers/hid/intel-thc-hid/intel-ipts/ipts-protocol.c b/drivers/hid/intel-thc-hid/intel-ipts/ipts-protocol.c
new file mode 100644
index 000000000..59e9ea4ed
--- /dev/null
+++ b/drivers/hid/intel-thc-hid/intel-ipts/ipts-protocol.c
@@ -0,0 +1,226 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Transport for THC ports in IPTS mode: plain SPI with a private framing.
+ */
+
+#include <linux/delay.h>
+#include <linux/string.h>
+
+#include "intel-thc-dev.h"
+#include "intel-thc-hw.h"
+#include "ipts-protocol.h"
+#include "ipts.h"
+
+/* Bulk transfers have no address phase, so the SPI opcode is zero. */
+#define THC_IPTS_SPI_OPCODE		0
+
+/* Clock used until the controller has been read, the slowest known-good one. */
+#define THC_IPTS_BOOT_SPI_HZ		7812500
+
+/* Time the controller needs after reset before it answers on the bus. */
+#define THC_IPTS_BOOT_MS		100
+
+static int thc_ipts_read_cfg(struct thc_ipts *idev)
+{
+	int ret, try;
+
+	for (try = 0; try < THC_IPTS_CFG_TRIES; try++) {
+		u32 got = 0;
+
+		memset(&idev->cfg, 0, sizeof(idev->cfg));
+		ret = thc_tic_pio_read(idev->thc, 0, THC_IPTS_CFG_SIZE, &got,
+				       (u32 *)&idev->cfg);
+		if (!ret && got == THC_IPTS_CFG_SIZE &&
+		    le32_to_cpu(idev->cfg.device_id) == THC_IPTS_TIC_ID)
+			return 0;
+
+		if (try + 1 < THC_IPTS_CFG_TRIES)
+			msleep(THC_IPTS_CFG_RETRY_MS);
+	}
+
+	dev_err(idev->dev,
+		"controller did not answer, last id 0x%08x, error %d\n",
+		le32_to_cpu(idev->cfg.device_id), ret ?: -EIO);
+
+	return ret ?: -EIO;
+}
+
+static int thc_ipts_spi_set(struct thc_ipts *idev, u32 hz, u32 mode)
+{
+	int ret;
+
+	/* No multi-packet transfers in this mode, so both sizes stay zero. */
+	ret = thc_spi_read_config(idev->thc, hz, mode, THC_IPTS_SPI_OPCODE, 0);
+	if (ret)
+		return ret;
+
+	return thc_spi_write_config(idev->thc, hz, mode, THC_IPTS_SPI_OPCODE,
+				     0, 0);
+}
+
+static u32 thc_ipts_spi_mode(u32 cfg)
+{
+	if (cfg & THC_IPTS_SPI_QUAD)
+		return THC_QUAD_IO;
+	if (cfg & THC_IPTS_SPI_DUAL)
+		return THC_DUAL_IO;
+
+	return THC_SINGLE_IO;
+}
+
+static int thc_ipts_touch_set(struct thc_ipts *idev, bool enable)
+{
+	u32 touch = le32_to_cpu(idev->cfg.touch_cfg);
+
+	touch &= ~(THC_IPTS_TOUCH_POWER_MASK | THC_IPTS_TOUCH_ENABLE |
+		   THC_IPTS_TOUCH_HID_REPORT);
+	touch |= THC_IPTS_TOUCH_POWER(enable ? THC_IPTS_TOUCH_POWER_ON : 0);
+	if (enable)
+		touch |= THC_IPTS_TOUCH_ENABLE | THC_IPTS_TOUCH_HID_REPORT;
+
+	return thc_tic_pio_write(idev->thc, THC_IPTS_CFG_TOUCH, sizeof(touch),
+				 &touch);
+}
+
+/**
+ * thc_ipts_start - Bring one port up
+ * @idev: port to start
+ *
+ * Select the SPI port, pulse the controller reset, read its configuration
+ * block and apply the SPI timing and touch engine settings it reports. A
+ * failure leaves the port quiesced, so the teardown unwinds from wherever
+ * this gave up.
+ *
+ * Context: Can sleep; the controller needs 100 ms to answer after reset.
+ * Return: 0 on success or a negative error code on failure.
+ */
+int thc_ipts_start(struct thc_ipts *idev)
+{
+	u32 hz, mode, cfg, div;
+	bool supported;
+	int ret;
+
+	ret = thc_interrupt_quiesce(idev->thc, true);
+	if (ret)
+		return ret;
+
+	ret = thc_port_select(idev->thc, THC_PORT_TYPE_SPI);
+	if (ret)
+		return ret;
+
+	ret = thc_supported(idev->thc, &supported);
+	if (ret)
+		return ret;
+	if (!supported)
+		return -ENODEV;
+
+	/* Without this the engines write into the configuration block. */
+	thc_spi_input_output_address_config(idev->thc, 0, THC_IPTS_BULK_ADDR,
+					    THC_IPTS_BULK_ADDR);
+
+	/*
+	 * Firmware may leave the engines armed with its PRD base: stop them
+	 * before the controller pushes frames into stale pages.
+	 */
+	thc_dma_unconfigure(idev->thc);
+	/* Free the tables a failed reset left behind. */
+	thc_dma_release(idev->thc);
+
+	ret = thc_ipts_spi_set(idev, THC_IPTS_BOOT_SPI_HZ, THC_SINGLE_IO);
+	if (ret)
+		return ret;
+
+	/* The first configuration read is unreliable without edge detect. */
+	thc_int_trigger_type_select(idev->thc, true);
+
+	/*
+	 * Firmware may leave the line released: assert and release it before
+	 * asking the controller anything.
+	 */
+	ret = thc_tic_reset(idev->thc, false);
+	if (ret)
+		return ret;
+
+	/* Out of reset from here: a teardown has to put it back. */
+	WRITE_ONCE(idev->state, THC_IPTS_RESET);
+
+	msleep(THC_IPTS_BOOT_MS);
+
+	ret = thc_ipts_read_cfg(idev);
+	if (ret)
+		return ret;
+
+	idev->vendor = le16_to_cpu(idev->cfg.vendor);
+	idev->product = le16_to_cpu(idev->cfg.product);
+	idev->max_rx = THC_IPTS_RX_BUF_SIZE(le32_to_cpu(idev->cfg.buf_sizes));
+	idev->max_tx = THC_IPTS_TX_BUF_SIZE(le32_to_cpu(idev->cfg.buf_sizes));
+	/* TX_BUF_SIZE() never goes below 64, so only the rx half can fail. */
+	if (idev->max_rx <= THC_IPTS_RX_HDR_SIZE) {
+		dev_err(idev->dev, "receive buffer of %zu bytes is too small\n",
+			idev->max_rx);
+		return -ENODEV;
+	}
+	/* The configuration block reports the bus timing as a divisor. */
+	cfg = le32_to_cpu(idev->cfg.spi_cfg);
+	div = THC_IPTS_SPI_CLKDIV(cfg);
+	if (div) {
+		hz = THC_IPTS_SPI_BASE_HZ / div;
+		if (cfg & THC_IPTS_SPI_CLKDIV8)
+			hz /= 8;
+		/*
+		 * Round up: the gear table is rounded to 100 Hz and takes the entry not
+		 * above the request.
+		 */
+		hz = DIV_ROUND_UP(hz, 100) * 100;
+	} else {
+		hz = 0;
+	}
+	mode = thc_ipts_spi_mode(cfg);
+	if (!hz) {
+		dev_warn_once(idev->dev, "controller reports divisor 0\n");
+		hz = THC_IPTS_BOOT_SPI_HZ;
+		mode = THC_SINGLE_IO;
+	}
+
+	ret = thc_ipts_spi_set(idev, hz, mode);
+	if (ret) {
+		dev_warn(idev->dev,
+			 "cannot follow the SPI timing, going slow\n");
+		ret = thc_ipts_spi_set(idev, THC_IPTS_BOOT_SPI_HZ,
+				       THC_SINGLE_IO);
+		if (ret)
+			return ret;
+	}
+
+	ret = thc_interrupt_quiesce(idev->thc, false);
+	if (ret)
+		return ret;
+
+	ret = thc_ipts_touch_set(idev, true);
+	if (ret)
+		return ret;
+	WRITE_ONCE(idev->state, THC_IPTS_CONFIG);
+
+	return 0;
+}
+
+/**
+ * thc_ipts_stop - Tear one port down
+ * @idev: port to stop
+ *
+ * Stop the touch engine, keep the controller in reset and quiesce the port.
+ * The error path of a start calls this too, so it has to cope with a port
+ * that never came up.
+ *
+ * Context: Can sleep.
+ */
+void thc_ipts_stop(struct thc_ipts *idev)
+{
+	if (READ_ONCE(idev->state) >= THC_IPTS_CONFIG)
+		thc_ipts_touch_set(idev, false);
+
+	/* Keep the touch IC in reset until the next start. */
+	thc_tic_reset(idev->thc, true);
+	thc_interrupt_quiesce(idev->thc, true);
+	WRITE_ONCE(idev->state, THC_IPTS_DOWN);
+}
diff --git a/drivers/hid/intel-thc-hid/intel-ipts/ipts-protocol.h b/drivers/hid/intel-thc-hid/intel-ipts/ipts-protocol.h
new file mode 100644
index 000000000..aff52c0e9
--- /dev/null
+++ b/drivers/hid/intel-thc-hid/intel-ipts/ipts-protocol.h
@@ -0,0 +1,101 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#ifndef _IPTS_PROTOCOL_H_
+#define _IPTS_PROTOCOL_H_
+
+#include <linux/bitfield.h>
+#include <linux/bits.h>
+#include <linux/build_bug.h>
+#include <linux/types.h>
+
+/* Configuration block the controller keeps at address zero. */
+#define THC_IPTS_CFG_SIZE		64
+#define THC_IPTS_CFG_TOUCH		0x0c
+#define THC_IPTS_TIC_ID		0x43495424	/* "$TIC" */
+
+/* Bulk data window. The DMA engines have to be pointed here, not at zero. */
+#define THC_IPTS_BULK_ADDR		0x1000
+
+/* The block fills in while the controller starts, so $TIC is retried. */
+#define THC_IPTS_CFG_TRIES		10
+#define THC_IPTS_CFG_RETRY_MS		100
+
+#define THC_IPTS_CFG_KNOWN		40
+
+/* The block as far as this driver reads it, padded to its full size. */
+struct thc_ipts_cfg {
+	__le32	irq_cause;
+	__le32	error;		/* protocol error flags, not used */
+	__le32	buf_sizes;	/* Rx/Tx sizes, see *_BUF_SIZE() */
+	__le32	touch_cfg;	/* touch engine control, writable */
+	__le32	touch_state;	/* touch engine state, not used */
+	__le32	device_id;	/* THC_IPTS_TIC_ID after a good read */
+	__le32	spi_cfg;
+	__le16	vendor;
+	__le16	product;
+	__le32	revision;
+	__le32	fw_version;	/* changes on every reset, not a version */
+	u8	rest[THC_IPTS_CFG_SIZE - THC_IPTS_CFG_KNOWN];
+};
+
+static_assert(sizeof(struct thc_ipts_cfg) == THC_IPTS_CFG_SIZE);
+
+/* The core is handed the struct itself, so the offsets are part of the deal. */
+static_assert(offsetof(struct thc_ipts_cfg, buf_sizes) == 0x08);
+static_assert(offsetof(struct thc_ipts_cfg, touch_cfg) == 0x0c);
+static_assert(offsetof(struct thc_ipts_cfg, spi_cfg) == 0x18);
+static_assert(offsetof(struct thc_ipts_cfg, vendor) == 0x1c);
+static_assert(offsetof(struct thc_ipts_cfg, product) == 0x1e);
+static_assert(offsetof(struct thc_ipts_cfg, revision) == 0x20);
+static_assert(offsetof(struct thc_ipts_cfg, device_id) == 0x14);
+
+/* Buffer sizes are stored as (size / 64) - 1, Rx in bits 13:0, Tx in 23:14. */
+#define THC_IPTS_DMA_UNIT		64
+#define THC_IPTS_RX_BUF_SIZE(val)	\
+	((size_t)(FIELD_GET(GENMASK(13, 0), (val)) + 1) * THC_IPTS_DMA_UNIT)
+#define THC_IPTS_TX_BUF_SIZE(val)	\
+	((size_t)(FIELD_GET(GENMASK(23, 14), (val)) + 1) * THC_IPTS_DMA_UNIT)
+
+#define THC_IPTS_TOUCH_ENABLE		BIT(0)
+#define THC_IPTS_TOUCH_HID_REPORT	BIT(2)
+#define THC_IPTS_TOUCH_POWER_ON	3
+#define THC_IPTS_TOUCH_POWER_MASK	GENMASK(5, 3)
+#define THC_IPTS_TOUCH_POWER(val)	\
+	FIELD_PREP(THC_IPTS_TOUCH_POWER_MASK, (val))
+
+#define THC_IPTS_SPI_CLKDIV(val)	FIELD_GET(GENMASK(3, 1), (val))
+#define THC_IPTS_SPI_CLKDIV8		BIT(4)
+#define THC_IPTS_SPI_DUAL		BIT(6)
+#define THC_IPTS_SPI_QUAD		BIT(7)
+/* Base clock of the SPI gears; the divisor is relative to it. */
+#define THC_IPTS_SPI_BASE_HZ		125000000
+
+/* Code and length in front of the payload; the long one is inbound. */
+#define THC_IPTS_RX_HDR_SIZE		64
+#define THC_IPTS_TX_HDR_SIZE		8
+
+/**
+ * enum thc_ipts_state - how far the port has been brought up
+ * @THC_IPTS_DOWN: no controller, nothing set up on the port
+ * @THC_IPTS_RESET: out of reset, configuration not read yet
+ * @THC_IPTS_CONFIG: configuration read, engines not configured
+ * @THC_IPTS_DMA: DMA engines configured and may be written to
+ * @THC_IPTS_UP: HID device registered
+ *
+ * The steps only move forward while the port starts and only backward while
+ * it stops. A failure therefore leaves the port at the last step that
+ * completed, and the teardown knows how far to unwind.
+ */
+enum thc_ipts_state {
+	THC_IPTS_DOWN,
+	THC_IPTS_RESET,
+	THC_IPTS_CONFIG,
+	THC_IPTS_DMA,
+	THC_IPTS_UP,
+};
+
+struct thc_ipts;
+
+int thc_ipts_start(struct thc_ipts *idev);
+void thc_ipts_stop(struct thc_ipts *idev);
+
+#endif /* _IPTS_PROTOCOL_H_ */
diff --git a/drivers/hid/intel-thc-hid/intel-ipts/ipts.h b/drivers/hid/intel-thc-hid/intel-ipts/ipts.h
new file mode 100644
index 000000000..ed41f3ecb
--- /dev/null
+++ b/drivers/hid/intel-thc-hid/intel-ipts/ipts.h
@@ -0,0 +1,49 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#ifndef _IPTS_H_
+#define _IPTS_H_
+
+#include <linux/device.h>
+#include <linux/types.h>
+
+#include "ipts-protocol.h"
+
+#define PCI_DEVICE_ID_INTEL_THC_LKF_PORT1	0x98d0
+#define PCI_DEVICE_ID_INTEL_THC_LKF_PORT2	0x98d1
+#define PCI_DEVICE_ID_INTEL_THC_TGL_LP_PORT1	0xa0d0
+#define PCI_DEVICE_ID_INTEL_THC_TGL_LP_PORT2	0xa0d1
+#define PCI_DEVICE_ID_INTEL_THC_TGL_H_PORT1	0x43d0
+#define PCI_DEVICE_ID_INTEL_THC_TGL_H_PORT2	0x43d1
+#define PCI_DEVICE_ID_INTEL_THC_ADL_S_PORT1	0x7ad8
+#define PCI_DEVICE_ID_INTEL_THC_ADL_S_PORT2	0x7ad9
+#define PCI_DEVICE_ID_INTEL_THC_ADL_P_PORT1	0x51d0
+#define PCI_DEVICE_ID_INTEL_THC_ADL_P_PORT2	0x51d1
+#define PCI_DEVICE_ID_INTEL_THC_ADL_M_PORT1	0x54d0
+#define PCI_DEVICE_ID_INTEL_THC_ADL_M_PORT2	0x54d1
+#define PCI_DEVICE_ID_INTEL_THC_RPL_S_PORT1	0x7a58
+#define PCI_DEVICE_ID_INTEL_THC_RPL_S_PORT2	0x7a59
+
+struct thc_device;
+
+/**
+ * struct thc_ipts - state of one THC port in IPTS mode
+ * @dev: device used for resources and logging
+ * @thc: shared THC core context
+ * @cfg: configuration block last read from the controller
+ * @vendor: vendor ID the controller reports for its HID device
+ * @product: product ID the controller reports for its HID device
+ * @max_rx: largest frame the controller may send, in bytes
+ * @max_tx: largest frame the driver may send, in bytes
+ * @state: how far the port has been brought up, see enum thc_ipts_state
+ */
+struct thc_ipts {
+	struct device		*dev;
+	struct thc_device	*thc;
+	struct thc_ipts_cfg	cfg;
+	u16			vendor;
+	u16			product;
+	size_t			max_rx;
+	size_t			max_tx;
+	enum thc_ipts_state	state;
+};
+
+#endif /* _IPTS_H_ */
diff --git a/drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c b/drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c
new file mode 100644
index 000000000..481a6a082
--- /dev/null
+++ b/drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c
@@ -0,0 +1,124 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * PCI glue for the Intel Touch Host Controller in IPTS mode. Ports that
+ * the HIDSPI driver already claims are deliberately left out of the ID table.
+ */
+
+#include <linux/dma-mapping.h>
+#include <linux/module.h>
+#include <linux/pci.h>
+
+#include "intel-thc-dev.h"
+#include "ipts.h"
+
+static const struct pci_device_id thc_ipts_pci_ids[] = {
+	/* Lakefield */
+	{PCI_DEVICE_DATA(INTEL, THC_LKF_PORT1, NULL)},
+	{PCI_DEVICE_DATA(INTEL, THC_LKF_PORT2, NULL)},
+	/* Tiger Lake */
+	{PCI_DEVICE_DATA(INTEL, THC_TGL_LP_PORT1, NULL)},
+	{PCI_DEVICE_DATA(INTEL, THC_TGL_LP_PORT2, NULL)},
+	{PCI_DEVICE_DATA(INTEL, THC_TGL_H_PORT1, NULL)},
+	{PCI_DEVICE_DATA(INTEL, THC_TGL_H_PORT2, NULL)},
+	/* Alder Lake */
+	{PCI_DEVICE_DATA(INTEL, THC_ADL_S_PORT1, NULL)},
+	{PCI_DEVICE_DATA(INTEL, THC_ADL_S_PORT2, NULL)},
+	{PCI_DEVICE_DATA(INTEL, THC_ADL_P_PORT1, NULL)},
+	{PCI_DEVICE_DATA(INTEL, THC_ADL_P_PORT2, NULL)},
+	{PCI_DEVICE_DATA(INTEL, THC_ADL_M_PORT1, NULL)},
+	{PCI_DEVICE_DATA(INTEL, THC_ADL_M_PORT2, NULL)},
+	/* Raptor Lake */
+	{PCI_DEVICE_DATA(INTEL, THC_RPL_S_PORT1, NULL)},
+	{PCI_DEVICE_DATA(INTEL, THC_RPL_S_PORT2, NULL)},
+	{}
+};
+MODULE_DEVICE_TABLE(pci, thc_ipts_pci_ids);
+
+static int thc_ipts_probe(struct pci_dev *pci, const struct pci_device_id *id)
+{
+	struct thc_ipts *idev;
+	void __iomem *mem;
+	int ret;
+
+	idev = devm_kzalloc(&pci->dev, sizeof(*idev), GFP_KERNEL);
+	if (!idev)
+		return -ENOMEM;
+
+	idev->dev = &pci->dev;
+	pci_set_drvdata(pci, idev);
+
+	ret = pcim_enable_device(pci);
+	if (ret) {
+		dev_err(idev->dev,
+			"cannot enable the PCI function, error %d\n", ret);
+		return ret;
+	}
+
+	pci_set_master(pci);
+
+	mem = pcim_iomap_region(pci, 0, KBUILD_MODNAME);
+	ret = PTR_ERR_OR_ZERO(mem);
+	if (ret) {
+		dev_err(idev->dev, "cannot map the register space, error %d\n",
+			ret);
+		return ret;
+	}
+
+	ret = dma_set_mask_and_coherent(idev->dev, DMA_BIT_MASK(64));
+	if (ret)
+		ret = dma_set_mask_and_coherent(idev->dev, DMA_BIT_MASK(32));
+	if (ret) {
+		dev_err(idev->dev, "no usable DMA configuration, error %d\n",
+			ret);
+		return ret;
+	}
+
+	idev->thc = thc_dev_init(idev->dev, mem);
+	if (IS_ERR(idev->thc))
+		return PTR_ERR(idev->thc);
+
+	ret = thc_ipts_start(idev);
+	if (ret) {
+		thc_ipts_stop(idev);
+		return ret;
+	}
+
+	dev_info(idev->dev, "controller %04x:%04x rev %u\n",
+		 idev->vendor, idev->product, le32_to_cpu(idev->cfg.revision));
+	dev_dbg(idev->dev, "spi cfg 0x%08x, rx %zu tx %zu bytes\n",
+		le32_to_cpu(idev->cfg.spi_cfg), idev->max_rx, idev->max_tx);
+
+	return 0;
+}
+
+static void thc_ipts_remove(struct pci_dev *pci)
+{
+	struct thc_ipts *idev = pci_get_drvdata(pci);
+
+	thc_ipts_stop(idev);
+	pci_clear_master(pci);
+}
+
+static void thc_ipts_shutdown(struct pci_dev *pci)
+{
+	struct thc_ipts *idev = pci_get_drvdata(pci);
+
+	if (idev)
+		thc_ipts_stop(idev);
+}
+
+static struct pci_driver thc_ipts_driver = {
+	.name		= "intel-ipts",
+	.id_table	= thc_ipts_pci_ids,
+	.probe		= thc_ipts_probe,
+	.remove		= thc_ipts_remove,
+	.shutdown	= thc_ipts_shutdown,
+	/* Bring-up waits for the controller, up to a few seconds. */
+	.driver.probe_type = PROBE_PREFER_ASYNCHRONOUS,
+};
+module_pci_driver(thc_ipts_driver);
+
+MODULE_AUTHOR("Emfox Zhou <emfox@debian.org>");
+MODULE_DESCRIPTION("IPTS transport for the Intel Touch Host Controller");
+MODULE_LICENSE("GPL");
+MODULE_IMPORT_NS("INTEL_THC");
