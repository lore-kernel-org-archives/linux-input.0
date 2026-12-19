Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797650735;
	b=2L8wXlrbYkbRBg/IwAie+NMrtOQuDGZpKqON5qmUvi038MZu/xl7jwZEDTPf4ITVffTt
	 XfxVMX3uo0//eooqrwZXp6+Mahbb1PdR6ztBLgl69bpyDzWDk6cbyNX8xB05ddXna8mjZ
	 wc6A/AnGE2SabKatCHmUkqwNgE8PcUHDcBBNXB3hYLpRWTi7mjCl9J90/fZZGFsWVh/z4
	 N+w9R360WU5kQGlmybAvH+DbmpxERbNy3jZ/ZQ5MSG19TY/ZNs54rYgS9OBxf/us/mb/J
	 9PAuxYTDtzibQZ+Cxic5kOAPWKTa80npWvsELECDcHpdLOLcKmFpJVq9HmhOBIziPAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797650735;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Debian-User;
	bh=sazf4uCFgO3hX9QV65P+0Ufbfg0Af8idiFnIMRawHIM=;
	b=KOjzdEsC6XAa+qE9YfqE46nXPUgg3Uw2cuPSSdpBLqyrxmZM72DktDCzQM7mBnLztFtW
	 47gq8x3qilARuHmV8aKTihaGfvgLXQxxMb6RbzhdrDr6FAFLuEO2VTkcnPlafeBSF/qJs
	 glnHBv1++RuSaJsbZYRD4e1/UoVfCmp8C4mpdwqkibpvrwImG5Q9NSnwqCqHMiEuaYQPN
	 uHzz7dKCbuN5+umigdJkQD8VbT3STsu3WH637D/E+jNjk44Wb5kHpld0NE7QpzwSX2UV5
	 y1KgM9wsKvkPIeFyo885WVs9ulqbFhpMmkw1Rm1MO8zQSHlBa51v/whydDa31sEE7jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=gynszH3S;
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5F66606A332;
	Sat, 19 Dec 2026 03:25:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5F66606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=gynszH3S
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=sazf4uCFgO3hX9QV65P+0Ufbfg0Af8idiFnIMRawHIM=; b=gynszH3SsXrG1e219tQGfNZO2G
	vWueIKx37qycaKouEabcGEuaoLt/VUqplpTLdOhuLDOmAXis01MeCsFkNzo7xvzq+Of5Tdr5JFuuR
	8L0Ijyf/dGVPcMjNB3o/sco4jb0qUQwolD+cKKsYQmdCJzFC+M5hVT29DiNIRwVGTN9G+803C6Yyt
	0twryapDZpjqKvwWDJvxkQLhm1ItctGKHgNWViCqfFQobkQHwdhaUL4iTMLpXX+6jVjoNVa5z8HM4
	2zitwIvL+Y4wfG3Kxf8FCNksb38ekmsWjP5fHKtS/+VbLzYDEXQx8uiltxTYXceBoV1uY3PLbhMKZ
	spO8RHGg==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xel4b-000zBP-2x;
	Sat, 19 Dec 2026 03:25:30 +0000
From: Emfox Zhou <emfox@debian.org>
To: Even Xu <even.xu@intel.com>,
	Xinpeng Sun <xinpeng.sun@intel.com>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v10 2/2] HID: intel-thc-hid: quickspi, quicki2c: Skip empty DMA reads
Date: Sat, 19 Dec 2026 11:25:08 +0800
Message-ID: <20261219032508.11-3-emfox@debian.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261219032508.11-1-emfox@debian.org>
References: <20261219032508.11-1-emfox@debian.org>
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

thc_rxdma_read_safe() can return success without reading a frame,
reporting a length of zero. Both interrupt handlers currently process
the buffer even in this case.

QuickSPI rejects the stale buffer as an invalid frame length, while
QuickI2C interprets the previous frame again and may resend its
report.

Skip buffer processing when the DMA read length is zero. This still
allows QuickI2C to handle a reset acknowledgment: its protocol length
field is zero, but the DMA read contains a frame.

Fixes: 4138f21115ae ("HID: intel-thc-hid: intel-quickspi: Complete THC QuickSPI driver")
Fixes: 66b59bfce6d9 ("HID: intel-thc-hid: intel-quicki2c: Complete THC QuickI2C driver")
Signed-off-by: Emfox Zhou <emfox@debian.org>
Reviewed-by: Even Xu <even.xu@intel.com>
---
 drivers/hid/intel-thc-hid/intel-quicki2c/pci-quicki2c.c | 3 +++
 drivers/hid/intel-thc-hid/intel-quickspi/pci-quickspi.c | 3 +++
 2 files changed, 6 insertions(+)

diff --git a/drivers/hid/intel-thc-hid/intel-quicki2c/pci-quicki2c.c b/drivers/hid/intel-thc-hid/intel-quicki2c/pci-quicki2c.c
index 387a2d643a..a91a3bb762 100644
--- a/drivers/hid/intel-thc-hid/intel-quicki2c/pci-quicki2c.c
+++ b/drivers/hid/intel-thc-hid/intel-quicki2c/pci-quicki2c.c
@@ -301,6 +301,9 @@ static int handle_input_report(struct quicki2c_device *qcdev)
 		if (ret)
 			return ret;
 
+		if (!report_len)
+			continue;
+
 		if (!pkt->len) {
 			if (qcdev->state == QUICKI2C_RESETING) {
 				qcdev->reset_ack = true;
diff --git a/drivers/hid/intel-thc-hid/intel-quickspi/pci-quickspi.c b/drivers/hid/intel-thc-hid/intel-quickspi/pci-quickspi.c
index 636c8dd791..f7e6fc7f63 100644
--- a/drivers/hid/intel-thc-hid/intel-quickspi/pci-quickspi.c
+++ b/drivers/hid/intel-thc-hid/intel-quickspi/pci-quickspi.c
@@ -335,6 +335,9 @@ static irqreturn_t quickspi_irq_thread_handler(int irq, void *dev_id)
 				goto end;
 			}
 
+			if (!input_len)
+				continue;
+
 			quickspi_handle_input_data(qsdev, input_len);
 		}
 	}
