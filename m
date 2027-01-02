Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798891977;
	b=A7zw/ceH+fpe3mVXZmegLZocsOUIY3T81EEu0+7wo/i5mQ76y0H1TQrIcoJx3Z+ly8kJ
	 szu83qcNxUhoX1WRx4HZAUGrh6x5ePNJmAqWyrPmiewe6RG/bHEmm3wVPUftCmG/HRfND
	 ncMtlathJ8Z9ebViUCmDxWh68RGB9a8GCIimu05xd+nR7S0crLRtZktj8RGHDxcULwUMp
	 mkVwl6ahDCJ4Vv7Vf2O7/5YD7OQLgtsKH8adMSTjTOCof+XBhEYLPIwd29uCksTtCipo5
	 HlKvhFfxn8/ypWNbgPZr6SJJDwzba12bynuHbGDnD6nkXAG/gTYI8VGKPH71okD55ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798891977;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=a5Kb7hZw/wX7ZNpYSy+gaLpG5zmUv2BtSa+X13frc+4=;
	b=EzghPbxdkYEQB6O+ssqno5p/h4VCV22y8ePGZo4HhrO1pHz3PKqtCkIHqVqhrVeZ7YlC
	 2eCvGiS8oE91h/qYRR8S5DW8t4FCE3Lh4+7EEYA0hY2OGOJIopR0ruAVMcXTMcTlORiOo
	 tSdQzjIGxa27NgZcUrGEa4M2AUcxY2GuihsfhvU/jmmN9C5OTcr1MY+ZxiWqDN+ip11GD
	 q+IB6mNHDvxwvRRTt6V3Vg1yUM+w4XTvJ8/sX3/MZQsa2PNFISoSuYJ0EGZF1xogDFzmX
	 NrqPfe9B+PYuNDAZTJBXpqCoxVmumwCTAFa5912efgxfqPrZk7WEkqumwVgG/4T7ATA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nura.eco;
	spf=pass smtp.mailfrom=nura.eco;
	dkim=pass header.d=nura.eco header.i=@nura.eco header.a=rsa-sha256 header.s=key1 header.b=L8MTqViZ;
	arc=none smtp.remote-ip=95.215.58.101
Received: from out-101.mta1.migadu.com (out-101.mta1.migadu.com [95.215.58.101])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D12DB606A688
	for <linux-input@vger.kernel.org>; Sat,  2 Jan 2027 12:12:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D12DB606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=nura.eco
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nura.eco
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nura.eco header.i=@nura.eco header.a=rsa-sha256 header.s=key1 header.b=L8MTqViZ
X-Envelope-To: linux-input@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=MQE/Lhv2KKCeWV3fu6GllCzJNC+xbEFXIIrnZ9prPe8=;
 c=simple/simple; d=nura.eco;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798891974; v=1; x=1799496774;
 b=L8MTqViZtBfx3RKhH2KiXaBNbNXxbziYiGO25pXIjMX2xRNDxn2eQUDwBknWblqXDLyL+1pz
 9RMJgjb6JyK/DXtkEB0H3ZtBOX6rmxXx63SW2ywR0Z0QPyMa1w/YzwphEEJ04IujR4BERAo4k2c
 F0PWOOEp5xwUR+WBa5hJimroOoXKZgtC/KaQZbcC2ONN6Zb7a3PIjID+gcw9yA3Nx7Pp3Dpj6MZ
 aXb+SgAUHElQgKQIVQuXhuUHjt0thO8x7hZWtOmta4NdWlYczCwDWacg9Gw91pUGI49XQiRuHh8
 vrQtogR9G4nireaXo0QZLsiGJqJ8RsMeO3n6ZbUqLJffw==
X-Envelope-To: linux-input@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 4fb20cb390fbfad9;
	Sat, 02 Jan 2027 12:12:54 +0000
X-Mizu-Trace-ID: 4fb20cb390fbfad9
X-Migadu-Flow: FLOW_OUT
From: Anton Bambura <jenneron@nura.eco>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-input@vger.kernel.org,
	linux-iio@vger.kernel.org,
	~postmarketos/upstreaming@lists.sr.ht,
	Vivek Desai <aqemail@gmail.com>
Subject: [PATCH v2 1/2] iio: inkern: add iio_channel_has_attribute
Date: Sat,  2 Jan 2027 14:12:04 +0200
Message-ID: <20270102121205.101216-2-jenneron@nura.eco>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20270102121205.101216-1-jenneron@nura.eco>
References: <20270102121205.101216-1-jenneron@nura.eco>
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

iio_channel_has_attribute() checks whether a channel advertises an
attribute taking info_exist_lock to serialize with provider removal.

Signed-off-by: Anton Bambura <jenneron@nura.eco>
Tested-by: Vivek Desai <aqemail@gmail.com>
---
 drivers/iio/inkern.c         | 13 +++++++++++++
 include/linux/iio/consumer.h | 10 ++++++++++
 2 files changed, 23 insertions(+)

diff --git a/drivers/iio/inkern.c b/drivers/iio/inkern.c
index 565beff763a8a..fbc09f258cbba 100644
--- a/drivers/iio/inkern.c
+++ b/drivers/iio/inkern.c
@@ -945,6 +945,19 @@ int iio_get_channel_type(struct iio_channel *chan, enum iio_chan_type *type)
 }
 EXPORT_SYMBOL_NS_GPL(iio_get_channel_type, "IIO_CONSUMER");
 
+int iio_channel_has_attribute(struct iio_channel *chan,
+			      enum iio_chan_info_enum attribute)
+{
+	struct iio_dev_opaque *iio_dev_opaque = to_iio_dev_opaque(chan->indio_dev);
+
+	guard(mutex)(&iio_dev_opaque->info_exist_lock);
+	if (!chan->indio_dev->info)
+		return -ENODEV;
+
+	return iio_channel_has_info(chan->channel, attribute);
+}
+EXPORT_SYMBOL_NS_GPL(iio_channel_has_attribute, "IIO_CONSUMER");
+
 static int iio_channel_write(struct iio_channel *chan, int val, int val2,
 			     enum iio_chan_info_enum info)
 {
diff --git a/include/linux/iio/consumer.h b/include/linux/iio/consumer.h
index b9593d24950cd..fc54645a825dc 100644
--- a/include/linux/iio/consumer.h
+++ b/include/linux/iio/consumer.h
@@ -356,6 +356,16 @@ int iio_read_avail_channel_attribute(struct iio_channel *chan,
 int iio_get_channel_type(struct iio_channel *channel,
 			 enum iio_chan_type *type);
 
+/**
+ * iio_channel_has_attribute() - check whether a channel advertises an attribute
+ * @chan:		The channel being queried.
+ * @attribute:		The info attribute to check.
+ *
+ * Returns 1 if advertised, 0 if absent, or an error code
+ */
+int iio_channel_has_attribute(struct iio_channel *chan,
+			      enum iio_chan_info_enum attribute);
+
 /**
  * iio_read_channel_offset() - read the offset value for a channel
  * @chan:		The channel being queried.
-- 
2.56.1

