Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980656;
	b=qnZtb7mVssw9F/UHekLEJYex+yGMp7bvugOgHgiMRea55NpS3cd5J5VjC5vCgVeBDGTr
	 X4f78g8DOm5Kjd6FhWOes6dSE3yvpJj8dNeX2Ft+d1+Bw/0GWRmTG0hN9ba0Ps2Zij7S8
	 QLGzC0NUrtgCkZMlXJyJV/rwftxRjma6rnm03ReYLyUe7jDxtIZXrf1BUq63wCPqz+XXj
	 LshzEGKdLc+vWxCiythGnzzlmMlNPf2060wF2J+A79Cyu5Gym5+1iqY98/QKMK4HNYEq5
	 Se+uBLRuS/u/ukZZFBJXBQ3NbUDeayx+l+VkGGZbftQ4f7RTbWxb9Qg9b8Yv64o/dZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980656;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Debian-User;
	bh=d4KNBNmN2ErPO+C6HFnTPUrXtLKx7jj3xndFH+ogiDo=;
	b=dPP+NW10P0PyZ00xIYhrAuFjANNea3DeFOYyZ5TLNHFNVHpO3RATlUiBQIMjTxxc8slQ
	 QtgQOY7UdpH5xLMfxvrC6zNgC4eHJxkvMaduX15eZsREmLvTak1ilDci8FDAmy2m14ow6
	 Ot83NhueQ5Ed3xvkkZB1TwPZlnSerHwNOKwc1qh6dFq9tCFiLqEP/Dh3s0AjiTMlPuAyj
	 GLQWWuhK8EK7/YMboP3RbTUeOqALb0jINAHMau1Av/fhI8eSz9PAt0nH41HLKuCGunsHc
	 b8Bxs/CfksqEDR/OhtYavuZEl/FccuGQfNDuvuhm8A4fJfRuwrFaW6yzrYziKCD7kZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=D8qJQ68d;
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82831606A31D;
	Fri, 11 Dec 2026 09:17:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82831606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=D8qJQ68d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=d4KNBNmN2ErPO+C6HFnTPUrXtLKx7jj3xndFH+ogiDo=; b=D8qJQ68d+rs4E/wyy0cq1wHG7o
	QOjBXbG6Z8LA7v5vy5gyr/KDjDCc2LpKQbfp1OmBxvVgehUkj/GOZMXDrCdnzzQXXQMWsdZwD7NnP
	bdwKc85dXiLaWS4Tp4Dedtr8jHDGouvCxW/v32YnDf4kJBE2ZNLr+2eaXFcU/tZjsqZ1v7ndDRtpc
	mKduWaJNEv2lLs2BZvwaGamfqQv+BbO+XbKsGL28TOVErZh7plhTb9cqNTVsSaWzqWW1jfHZWYc12
	Y0SaNbGbmRzhFq8ziLgvmAyFdrSN9tQSFtG940xpk5ST240+c51nCf9VoGB9Pplj8fcsyJuw3JnyO
	IZIOuuBg==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xbwkt-001DAe-2n;
	Fri, 11 Dec 2026 09:17:32 +0000
From: Emfox Zhou <emfox@debian.org>
To: Even Xu <even.xu@intel.com>,
	Xinpeng Sun <xinpeng.sun@intel.com>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org
Subject: [PATCH v12 1/6] HID: intel-thc-hid: intel-thc: Add two APIs for IPTS mode
Date: Fri, 11 Dec 2026 17:17:07 +0800
Message-ID: <20261211091726.724817-1-emfox@debian.org>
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

Add thc_supported() and thc_tic_reset() to allow backends to check the
port capability and control the touch controller reset pin.

Signed-off-by: Emfox Zhou <emfox@debian.org>
---
 .../intel-thc-hid/intel-thc/intel-thc-dev.c   | 55 +++++++++++++++++++
 .../intel-thc-hid/intel-thc/intel-thc-dev.h   |  2 +
 2 files changed, 57 insertions(+)

diff --git a/drivers/hid/intel-thc-hid/intel-thc/intel-thc-dev.c b/drivers/hid/intel-thc-hid/intel-thc/intel-thc-dev.c
index 03d3b60b3..67541ea22 100644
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
 /* 125 MHz / (8 * N), with the low frequency bit set. */
 #define THC_SPI_FREQUENCY_2M2	2232143
 #define THC_SPI_FREQUENCY_2M6	2604167
diff --git a/drivers/hid/intel-thc-hid/intel-thc/intel-thc-dev.h b/drivers/hid/intel-thc-hid/intel-thc/intel-thc-dev.h
index be8a9605d..1b392c6b5 100644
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
