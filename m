Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679682;
	b=bWqHemhhmvAVSK7tUtHqtidqmvCq4SWpRuiLvP0MA6rQs+MgZkzOYki8zm8BI7XPzdH/
	 KiSt2Na8VbZTQ7or80UJeaoBdcRSSSL+ab8EpPlOSqFrS3EhVGFPYbif6Q6oRD2h/EW6R
	 AJdYyLdKgdc9z3Vy9voRXwYiiacKQKrHkNDlIosyUZvlryQjNaBHv4Uu1yDlHtsoLOvh+
	 ZygxKaiajQLKTEcA+zsZViT/BKJnA2Sx2ROXw3In14JSfV0TMo+5c9XRtHf3Iaj09+EWH
	 6X0uh8xDEUyS9FCOKBOsLmHbo+hTj4kVK+NT/AjngnzyCzcD9TEDMUKO/B7er9I9Itw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679682;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Debian-User;
	bh=yc7da0Esj7OrZtNcI27l7x+OcatsGphfUXvby3v0u2U=;
	b=rY2/d+N1Rl9mCdGUrpwuHzXmigVieJSie4bLk5m9WTK7YF/3EGA0TK+bffElMhoDfb2a
	 GOiN64G3OSWNHgFQ5MP0PLWGW094ml45i5qVa7u/p2CM+biFeJ4gjyx5izkSPIQV2soJ8
	 bntC65n09QC+z8XJ6xZxkVEsxaLtBUpqK/Goo8Silg/X0T1u0qUBgzfaIzZGj0CxMA0PD
	 nOjbM3zY1Hvq9YEk3enhbKDQ6mIfe/uma3+VCxpnsvNEFHQ6dg4AXlMyS9C0qmkWO6+69
	 hCiZCaimFcwqUfkgRDnDq9uTv/2i+eesTpfbl3KY8Sct3u15/2K21uysAMc3Z/+oDYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=BNJhFfZh;
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F876606A32F;
	Sat, 19 Dec 2026 11:28:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F876606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=BNJhFfZh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=yc7da0Esj7OrZtNcI27l7x+OcatsGphfUXvby3v0u2U=; b=BNJhFfZhdcN2qiSsUyJDEvnVbq
	8vJd60uMtL9AAjvg2w+jgNPReGxmse/pu0XCFLt4HnAFRDdeYGr93AGkWAcxfyVu+VTuaHhaLHOru
	w6nKR2MQ95eUMZxE5vOW3KO2c8/TvRtVKq7zYrHbDAu3M5wd90ZnC+D6RfHyV5Ar35pz3DQ6Kwh3T
	DCqrzLtESM0QqZBrONzQ/l2on0j7CR/J+bltKXu/odTNA6RGcfbcHmMK1sojPQzsSiKeAVMpoGwUt
	cqlzCMZ5K36JK3y/apFWLmbg1xc5VQwmBWFPLTrkjqFzuLRKQRl8bm211LdJsjdNksN3bGe67p1G5
	CxrxsDGg==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xesbV-001FHP-1C;
	Sat, 19 Dec 2026 11:27:58 +0000
From: Emfox Zhou <emfox@debian.org>
To: Even Xu <even.xu@intel.com>,
	Xinpeng Sun <xinpeng.sun@intel.com>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org
Subject: [PATCH v13 1/6] HID: intel-thc-hid: intel-thc: Add two APIs for IPTS mode
Date: Sat, 19 Dec 2026 19:27:36 +0800
Message-ID: <20261219112741.11-2-emfox@debian.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261219112741.11-1-emfox@debian.org>
References: <20261219112741.11-1-emfox@debian.org>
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
