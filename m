Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797932516;
	b=Qco6Z5Ktp0AKDSg2O2+woB83o8/+bdveHnvoSgRb1CrWWF9ECoQuevEzOgY0NBqkcNYh
	 Ai2kmHAuktZPCkN/MC96ohzbPBa+ka5EMpeK94vscH6watBYdl4GLSHv2C2IDUqiAVAR+
	 zv1R9cl6yEa/IuQxmobeU+yEWHK4ClgK+auet9Rd/ocPrdnFy+abjZUPGTwahqxPZUwjV
	 S+1dqxjfn8XTeGvx9urxYQvQRtCsaVew1JtLkm6OnoURyiThipoTTu9EgD7ykbDTgb+su
	 aE9L+YbOZ2WozAq71R37cd7Q+ZdKEsuwir+gKYIzV4TCa9pm5eBfTgk8LuP6OYNNfaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797932516;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=+OYIgOFOQ1NoF0pdE3xZNaoC3dWMIEahdHaKjupva7Q=;
	b=T0gvHjg0RLAGz92Izr56T63lUuCdJFarCE+8MnuVXefArU7V4E3hp+kqA1Ghrd89Bi+n
	 cYZYra0bbcsUDWmQSJgPbZaH2dNULugVHW2GFpZ3ehzU33dsvCXvqgaEhiOcRxOZucoNd
	 ecE0pdUqOG+2JzUC+mIaPPfaQ/zrkYv+2fCjcy5fEJaHDyfbwl9900utMm8he5NQMQaq4
	 Dzh0Q8DcxV08V+elgUrp7LkMlTS1eXKrkssYxDPPXy/pOB714R4wC3aSmVApUwJbQgQN4
	 D1Xlp9t8DWV2lRlhu7yFKhSp5+pm9mHms/PZpNy5HkKXLlHiFsd1fqZto9cTbL6vjUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Df3z+7F5;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51DA5606A31A
	for <linux-input@vger.kernel.org>; Tue, 22 Dec 2026 09:41:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51DA5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Df3z+7F5
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so5163015e9.3
        for <linux-input@vger.kernel.org>; Tue, 22 Dec 2026 01:41:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797932515; x=1798537315; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+OYIgOFOQ1NoF0pdE3xZNaoC3dWMIEahdHaKjupva7Q=;
        b=Df3z+7F5j/6V4IIOGSnkpglRcPDoL8ZRcAs8YLOuFoqZ/WGIaQH3DSNrQa/RDHZue+
         AlHaDOEYcuzfgaUyQUNFZpB++3wpsm4e7z7y6Z4qe212uZrXjAs7EWu9iXqR/tcRxO8X
         ZqAv1tuMNQVvogyNcSf7SZrcyrhHw7M/b5M3Iir6poZPTwt250dAzsBlqQ775n5LRPRP
         kREJvkCjn7OKytHRz/BInlN6YM47Mk4B88iPaNUR76IdbOhI59zrn8oSu5HNtDV6KTst
         5NAFDhHRFvTq96FIGVuQsz9zRmIG44t+owUsq5MISiekctQVDtsKzl0zewrSZwCFE29J
         sD0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797932515; x=1798537315;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+OYIgOFOQ1NoF0pdE3xZNaoC3dWMIEahdHaKjupva7Q=;
        b=rA1vHsdtRv4wEeMSi0pQYT2TSFxtzKEMiuYwiplmhmFcH+rSiW6RGakW4BGuaNRR9P
         AezEkRKcz04h1FHuzXY44eVU2HVofCDZhxhVq5f+kWvnx/Iy5N1Htr2k3nT8CH6ToTCQ
         Jn+V3LOCe6onIUjkSRz/6TwPbcU9fRAf5QTlGzD1DRjXyJ37+cVxujrtPzmUoIAMSYw0
         hRHjP08JhpI8K3F4Y3oBJO5fAvACAs60jutH5iWEoH3pKiTbzBmCjNeXjl/Q5qP6cags
         yVY6z9O91LruewogBXwbLeb/otNba3x39a4qz+KRzx33if3PavlqPBUhr/b/xxCK34Qi
         je0A==
X-Forwarded-Encrypted: i=1; AL+hErHFI910ufK2lpX9EvCsvW4pvsgpzDMJyGO9k9z4Eisl8IpCDVF1JmikhRwANPHjodr+MTN6uSHj06KGiw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGWXb7SPePcWAwSz1oHbgZkx8KUk73wpcSJvkmaVXnza9zQSsD8
	0q4iAInBlsBt2AzIyvA2LmLaLUwxpyIi5DYzCn20DSpwBSJzZS3JmILr
X-Gm-Gg: AZFdTZc56JUJRSKJpKhnT14V65X8f3wIXsX7TlPN7+1TY1T+04JY8ofpWdKhuFgVTT+
	mn+9Ue+juIRIiKUa5C4udn2bsMlj5hyKES9d+chP6fiyCAUs7JEM9LSDEuIvKPc08wVSTfszKyF
	0tZkuUQp5ioyg8e0zsDK8BQCsha/2W1OFnict5GSI4QiTYjQYSOsqbJyfQx0yOchjbzQGnBeYJZ
	Bb2x42lP8WqbhZSR+LRQJl8dQYxWYWp1yd8hJCcu3BK5aL/lfN6LZxjzT2XGNSFUsGDbt1jQ2kh
	1rM7rLh/7Td9OMWhiu3JXi15fjnYs87mXfR3Ct5DMGNQeLXjHWuM+OdA0ZjpfzzAMrZwG/XNgkm
	F8FQPuOPeyUnvUZeoghfLG12q33HQFJEFjuTvecKcUV2EPPvLxqun9T94Uvydlg/y3eGbd8Xe0t
	PkUlm+YJJI4E2yH519+vPr/aITyVIExkunspCl7UsRXzwhiyVAxeYMiVaPW4TCgHRX/fZkdsATW
	kaABsBxid/QlVX1t1Osb0u1UbTNtWl/T98E3qy3ScloXwrTjS2XlQJOEYW+Aia9Q8z0EXIvcI5V
	WAXRgZLDv94vpIgZAXg/9PKLgYpyndJSujbbPvAdNg==
X-Received: by 2002:a05:600c:c096:b0:4bd:a39f:2316 with SMTP id 5b1f17b1804b1-4bdcf8c0371mr21311525e9.12.1797932514779;
        Tue, 22 Dec 2026 01:41:54 -0800 (PST)
Received: from mbp16 ([79.112.76.191])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056a43sm256601495e9.14.2026.12.22.01.41.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:41:54 -0800 (PST)
From: =?UTF-8?q?Ignacio=20Gallegos=20S=C3=A1nchez?= <igallaecus@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>,
	Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
	Jiri Kosina <jikos@kernel.org>
Cc: Benjamin Tissoires <bentiss@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/3] HID: hid-sensor-hub: Reject feature values that don't fit in the field
Date: Tue, 22 Dec 2026 10:41:21 +0100
Message-ID: <20261222094123.30757-2-igallaecus@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222094123.30757-1-igallaecus@gmail.com>
References: <20261222094123.30757-1-igallaecus@gmail.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When a value is too large for an unsigned field, hid-core logs a warning
and sends the low bits. For signed fields hid_set_field() returns an error
instead.

Every value that the sensor drivers write goes through
sensor_hub_set_feature(), so this affects the report interval, the
sensitivity, the report latency and the custom sensors. For example,
writing a sensitivity of 70000 to a 16-bit field sets it to 4464 and
returns success. If the low bits are 0, the sensor gets a 0, which selects
the default in the case of the report interval.

Return an error for unsigned fields too. The check only looks at the size
of the field and not at its logical range, because there are sensors that
adjust values out of that range themselves.

Signed-off-by: Ignacio Gallegos Sánchez <igallaecus@gmail.com>
---
 drivers/hid/hid-sensor-hub.c | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/drivers/hid/hid-sensor-hub.c b/drivers/hid/hid-sensor-hub.c
index 81c8e72..8ec0ba1 100644
--- a/drivers/hid/hid-sensor-hub.c
+++ b/drivers/hid/hid-sensor-hub.c
@@ -187,6 +187,17 @@ int sensor_hub_remove_callback(struct hid_sensor_hub_device *hsdev,
 }
 EXPORT_SYMBOL_GPL(sensor_hub_remove_callback);
 
+static int sensor_hub_set_field(struct hid_field *field, unsigned int offset,
+				__s32 value)
+{
+	/* hid-core rejects these for signed fields, but truncates the others */
+	if (field->logical_minimum >= 0 && field->report_size < 32 &&
+	    (u32)value >= BIT(field->report_size))
+		return -EINVAL;
+
+	return hid_set_field(field, offset, (__force __s32)cpu_to_le32(value));
+}
+
 int sensor_hub_set_feature(struct hid_sensor_hub_device *hsdev, u32 report_id,
 			   u32 field_index, int buffer_size, void *buffer)
 {
@@ -209,8 +220,8 @@ int sensor_hub_set_feature(struct hid_sensor_hub_device *hsdev, u32 report_id,
 	buffer_size = buffer_size / sizeof(__s32);
 	if (buffer_size) {
 		for (i = 0; i < buffer_size; ++i) {
-			ret = hid_set_field(report->field[field_index], i,
-					    (__force __s32)cpu_to_le32(*buf32));
+			ret = sensor_hub_set_field(report->field[field_index],
+						   i, *buf32);
 			if (ret)
 				goto done_proc;
 
@@ -220,8 +231,8 @@ int sensor_hub_set_feature(struct hid_sensor_hub_device *hsdev, u32 report_id,
 	if (remaining_bytes) {
 		value = 0;
 		memcpy(&value, (u8 *)buf32, remaining_bytes);
-		ret = hid_set_field(report->field[field_index], i,
-				    (__force __s32)cpu_to_le32(value));
+		ret = sensor_hub_set_field(report->field[field_index], i,
+					   value);
 		if (ret)
 			goto done_proc;
 	}
-- 
2.56.1

