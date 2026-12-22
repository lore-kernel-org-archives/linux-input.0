Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797928297;
	b=dPyxEY4qMqCHYMQE0mGnscT9g5lFjFBeUR5c89PbhPZGW1xeTFxTXz9UBdQfz29MLUJZ
	 yg++Q00XY2goXPEE1CXG/DJI9eaLrs24c1Fbw5iOpqhdFR/eguOfMP74JXyan7prKMZ1o
	 rOoFFpLdGNLv5KkbUkiycBVTQBczMGKCrZevHd4vkWHWmQyz0vR3Owx5gENFg/M30iAp9
	 XAtYxjMHbbKN5564AJLz2etN1IKUNV/dHB/2OY9BiM2yOfUdYHp17R7+yYH8wLvEM9a66
	 3r+/RrUKt32v2IVikWSvAD9LM/5Xk0D0xh0n6lXQqwFx5msSLXPjgRFPUi3LYee6kXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797928297;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Debian-User;
	bh=yc7da0Esj7OrZtNcI27l7x+OcatsGphfUXvby3v0u2U=;
	b=BEFuQ0m7mvWUQvIHhhB2FFZB3BvgoR8Lq8iqrPWOHw8uechvG6Y0udu4Pfu8ekLGIBWn
	 6yBDoZr+v3sPkM8z01NWsjNGnsqTxpgIyXvI+4hyzLIX0PfWmmKBdyO6TV2eu+PUP80Pc
	 UaHhZhvm7foJ+I4KoDMEJMIsIDhgVXiPgr+Ub8nSdDnd/ncb4jxyrYytPtvlvi/tLirD4
	 98dlWp6DsDYtZJRFTPk9VTtzZG1jusM/YdDThq5reUZR+tWtfyhax0TJc8bLLl0Qms0wo
	 jTTJyCqdlZlF6rdoElvEop39rVbO9V06Q73pfacUXxa7eve1/lfMbTnv9KoKZzAddbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=AcxwO1qT;
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DA37606A31A;
	Tue, 22 Dec 2026 08:31:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DA37606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=AcxwO1qT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=yc7da0Esj7OrZtNcI27l7x+OcatsGphfUXvby3v0u2U=; b=AcxwO1qTn0t8ST1VOOFZQQszxw
	PWE+/uStYtNTm6crTJZZrhKQhUnUDyJHFA1kcpFGHizySAgnv0w0XR1wYHBVYQ1gLl3tvv5mGE9IE
	be5mjD5ck/0njuCQt6GhtP0rdW0iZEGpAb2sTUixCJF300qQmrw3+HXOimm4IQZncCDNFhpJdSaBD
	12otwivxFnaOq/d8JZNl8PWd8vB6tWGhL4dJ15u2EZWfXww0/SlEbOxdFMSyWfEciE6Uz8bNA2IZ/
	4WcYb26U4w4ddE9enotjfqTO+PMIyJlImYfY9s/X7r/Ehdn04JgpDqcbUlYfiOE6GCzmieHOdhBF2
	hZy2syyQ==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xfvHQ-001Nir-2m;
	Tue, 22 Dec 2026 08:31:32 +0000
From: Emfox Zhou <emfox@debian.org>
To: Even Xu <even.xu@intel.com>,
	Xinpeng Sun <xinpeng.sun@intel.com>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org
Subject: [PATCH v14 1/6] HID: intel-thc-hid: intel-thc: Add two APIs for IPTS mode
Date: Tue, 22 Dec 2026 16:31:09 +0800
Message-ID: <20261222083114.4-2-emfox@debian.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222083114.4-1-emfox@debian.org>
References: <20261222083114.4-1-emfox@debian.org>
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

Add thc_supported() and thc_tic_reset() to allow backends to check the
port capability and control the touch controller reset pin.

Signed-off-by: Emfox Zhou <emfox@debian.org>
Reviewed-by: Even Xu <even.xu@intel.com>
---
 .../intel-thc-hid/intel-thc/intel-thc-dev.c   | 55 +++++++++++++++++++
 .../intel-thc-hid/intel-thc/intel-thc-dev.h   |  2 +
 2 files changed, 57 insertions(+)

diff --git a/drivers/hid/intel-thc-hid/intel-thc/intel-thc-dev.c b/drivers/hid/intel-thc-hid/intel-thc/intel-thc-dev.c
index 7b4a58e141..923101e3c7 100644
--- a/drivers/hid/intel-thc-hid/intel-thc/intel-thc-dev.c
+++ b/drivers/hid/intel-thc-hid/intel-thc/intel-thc-dev.c
@@ -1111,6 +1111,61 @@ int thc_port_select(struct thc_device *dev, enum thc_port_type port_type)
 }
 EXPORT_SYMBOL_NS_GPL(thc_port_select, "INTEL_THC");
 
+/**
+ * thc_supported - Tell whether the port has a touch device interface
+ * @dev: THC device context
+ * @supported: Set to whether the port can drive a device
+ *
+ * Read the capability bit of the port control register. A port that is not
+ * supported answers nothing on the bus, so this is worth asking before the
+ * port is brought up.
+ *
+ * Return: 0 on success or a negative error code on failure.
+ */
+int thc_supported(struct thc_device *dev, bool *supported)
+{
+	u32 ctrl;
+	int ret;
+
+	ret = regmap_read(dev->thc_regmap, THC_M_PRT_CONTROL_OFFSET, &ctrl);
+	if (ret)
+		return ret;
+
+	*supported = ctrl & THC_M_PRT_CONTROL_PORT_SUPPORTED;
+
+	return 0;
+}
+EXPORT_SYMBOL_NS_GPL(thc_supported, "INTEL_THC");
+
+/**
+ * thc_tic_reset - Control the touch IC reset
+ * @dev: THC device context
+ * @hold: True to keep the touch IC in reset, false to reset and release it
+ *
+ * Assert the touch IC reset. If @hold is false, wait at least 1 ms
+ * before releasing it.
+ *
+ * Context: May sleep when @hold is false.
+ * Return: 0 on success or a negative error code on failure.
+ */
+int thc_tic_reset(struct thc_device *dev, bool hold)
+{
+	int ret;
+
+	/* DEVRST: 0 asserts the reset, 1 releases it. */
+	ret = regmap_write_bits(dev->thc_regmap, THC_M_PRT_CONTROL_OFFSET,
+				THC_M_PRT_CONTROL_DEVRST, 0);
+	if (ret || hold)
+		return ret;
+
+	usleep_range(1000, 2000);
+
+	return regmap_write_bits(dev->thc_regmap, THC_M_PRT_CONTROL_OFFSET,
+				 THC_M_PRT_CONTROL_DEVRST,
+				 THC_M_PRT_CONTROL_DEVRST);
+}
+EXPORT_SYMBOL_NS_GPL(thc_tic_reset, "INTEL_THC");
+
 #define THC_SPI_FREQUENCY_7M	7812500
 #define THC_SPI_FREQUENCY_10M	10416700
 #define THC_SPI_FREQUENCY_15M	15625000
diff --git a/drivers/hid/intel-thc-hid/intel-thc/intel-thc-dev.h b/drivers/hid/intel-thc-hid/intel-thc/intel-thc-dev.h
index be8a9605d0..1b392c6b5d 100644
--- a/drivers/hid/intel-thc-hid/intel-thc/intel-thc-dev.h
+++ b/drivers/hid/intel-thc-hid/intel-thc/intel-thc-dev.h
@@ -135,6 +135,8 @@ void thc_ltr_unconfig(struct thc_device *dev);
 u32 thc_int_cause_read(struct thc_device *dev);
 int thc_interrupt_handler(struct thc_device *dev);
 int thc_port_select(struct thc_device *dev, enum thc_port_type port_type);
+int thc_tic_reset(struct thc_device *dev, bool hold);
+int thc_supported(struct thc_device *dev, bool *supported);
 int thc_spi_read_config(struct thc_device *dev, u32 spi_freq_val,
 			u32 io_mode, u32 opcode, u32 spi_rd_mps);
 int thc_spi_write_config(struct thc_device *dev, u32 spi_freq_val,
