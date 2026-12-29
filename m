Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798512009;
	b=uaLZUAwRindWjGnwwl677irLSKCJrcRc6ySTPYrLGdcgRSv/cJ8HmlZPQS5J9YmIjv7l
	 tf0JK4yTXBabo3vRs85KSg4mbOxBJ2vfhVOLH1sZLlhlM4XH7a1/ctxWO1ijsP3OmzKzB
	 H8QJUSxlLEoqzxclfI6ieafF20qfRcTtNJe/rTLc2wSoXzO6ZYU/aqfsqZQ8xNn/JYr5z
	 /e3C1MW6i2P/52IPIg+uPPtLhfS3LEMJTk19iUqP//HQk6M/QMFW8rmmLODFFUzd/Tu2j
	 okAOX44dQVq1K2TjLeh9DieJugZGuortVjFi0uW1evE7IFXM/oIAgfkzr3XwwJo5kLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798512009;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Date:Message-ID;
	bh=v8czJlQjkCGW1wYwNOmx/o8VmJd2LPqqsi++qoUdbnk=;
	b=W6iuiRI7HKMEz1zDVzobtafa0Hb3Im/eJYxogb1ZHb3FeD9qWPwIhMdFaz/biFUqvr8F
	 T/5EQY/90RVzlYMVLPYRyM1xUk7xBUPM1WKMM3k2XrQNilGEU3R2FNylPb0vam/kRcD2r
	 dIRbwYsn/rfz837vjYOw54YKmPmArOkJztwFeU7QYwYvdH0b5Ypp+7VmzxBF3ogHsEdOP
	 8/+VBRI6J5QCONxqTgU7aA5qtQayqKog0Z5KQrzo8VVtv3Oc/HoB9MSYw8j0JIvvixw/g
	 RDBaV+boxnquY+irYv1/VzgbERi84qzrk60zv6h7UOrKHHq+ERDMnH6hbcTwb2hwagA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kitt80VJ;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09F69606A31F
	for <linux-input@vger.kernel.org>; Tue, 29 Dec 2026 02:40:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09F69606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kitt80VJ
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1a3c08d6928so6646509c88.0
        for <linux-input@vger.kernel.org>; Mon, 28 Dec 2026 18:40:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798512008; x=1799116808; darn=vger.kernel.org;
        h=message-id:date:content-transfer-encoding:content-type:mime-version
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v8czJlQjkCGW1wYwNOmx/o8VmJd2LPqqsi++qoUdbnk=;
        b=kitt80VJ/spaMTEpL4KT3SEHJd0azgvM3HGAn8HWbIrTmA++2mvO3gMSEqFGAMsyaI
         j5dNvXfSAWx/xeuGWOkqmScY9HSltA8lTnOhp1aUUhsQHb8oyoxOPvQNYX+rCnDJw5+f
         uYoVB7b+ss4DLcUHbe7C0pDWHwv/LOiZnjfpfEDHX0qGa6s3K0vWRE9ATDLzpiWnrc/i
         UowTgANrqGtBDOHEvwviLCEQsz2hhv3qFKrVl6KJx2SXdUWwn7kwD2HT1l+/xOd9KLgT
         JliAUniYHL7ETxTQii/h56KH0Hr90h57kPU7ObGLvCzGHOIc80os7+PImy4L8tFDADoV
         iDkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798512008; x=1799116808;
        h=message-id:date:content-transfer-encoding:content-type:mime-version
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=v8czJlQjkCGW1wYwNOmx/o8VmJd2LPqqsi++qoUdbnk=;
        b=BoAfGSMkj6y5A73S8UxNOsWLzKb64RVWkkRY8bUH6wc/mVwmj2XL5YaXny8VskAHXE
         sUPOEgZzYDXQONdD8n5gTK//Wt1zvPmR8pnrT+0iqR9yRcMb5NZwOmdRf55LI7aqI2WY
         mqrr7YNcQ9sbBl8yvEqwYRRlgcHcGHe9GmT/AakGpkQtQj2GAAaKRR6Q7RO4pK6jyIw0
         ZC+Pn34vqOvZz67H1ApYF0EB8Q+zqalZpX192oQkr9ygj1JRCnDXNjZFZrNZuYQm9P/+
         hjY8J0D18AB1S/fnZUIZiShTK9DMFvwAnHEQNyYAae3xmAEzWjpHXYIFqRwxnCefriAo
         8pyQ==
X-Gm-Message-State: AB4q+uHBXWqtWiTS8j+FFzQ3/U3gU8yjcJUsQtbobvYT6pP565EZwkgs
	4mhgg+/I3dUeS/WwmTLNT0N63Kt+Zj5Ux2vu9wzDOBM4+ITY7OO9n2PNf95a3/t8BjcGog==
X-Gm-Gg: AZFdTZdHDonk7lpBdDezJuWRqDu56e1QU3EFxNOFQFsrKSctISIymkO/O+BrM7gU9AY
	bdq86J9wpgEd3gunNOih3TWdfFAgDgpP/X1NKS/7FvOfny0cHAe8peNwqSwo0Qpsz6XFsJxbVFB
	vkz+mdjehiXLpBSLAXMP+7Jfu80Y8C3QXMQ4bLrtz9cEChnnx2kUOnCmHAk6ycvFg2I5WRlAJpN
	JIYhAwFcGA0ywX9uvqisUty9DV4YlTsWZbZMubJQ5MxzAr3h69LgYN9CnQkgl/RUeQSP7nftpj1
	uBLVarnCiPSFGz866mAkcNNtfu33MMoqYFeg6dMVzOsq3BF/+b/c/IIwxAKU4J7OIiI4uH0NTzt
	SVLAh0CcVw+wG/PgIuk7iq/ZXUA3y3Jby/Jafa/wz6rpd9s5c49yt0egbUzE5pNvkhVztLtMbIw
	ylp+rVxTWlcaLzJ3BrQOquu1GvoyuVom5ly9dmm/bVftXG25l8rtW48M4EcR4nh/sOkwTnIHMo1
	sT5tpGd6OK0gwmf5EbnB3qU65kLCMNeu7jimLHGOmK5Xl6HBj63pFtkjPEHzQiDf0dQ9HGPxiZN
	mG6u3QwFUvS6Iku6/et7Jwsy2WY/HmKdo6esAm85xM8w1j7eGfaA8f/0HQ==
X-Received: by 2002:a05:701a:cc94:20b0:1b7:8093:dd0b with SMTP id a92af1059eb24-1c9b2109cbamr18756544c88.1.1798512008033;
        Mon, 28 Dec 2026 18:40:08 -0800 (PST)
Received: from [172.26.70.161] ([129.146.27.131])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm99342221c88.11.2026.12.28.18.40.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 18:40:07 -0800 (PST)
From: Zhenao Chen <huocaijiasuo@gmail.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v4] Input: hideep - fix sysfs attribute permissions
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Date: Tue, 29 Dec 2026 10:39:36 +0800
Message-ID: <179851197644.15736.9001173463068956824@gmail.com>

The version and product_id sysfs attributes only provide a show
callback, but they are declared with mode 0664, so they appear
writable even though there is no store callback behind them.
Declare them with mode 0444 to match their read-only nature.

The update_fw attribute only provides a store callback, but it is
also declared with mode 0664. Declare it with mode 0200 so that it
is write-only for the owner and not group-writable.

Fixes: 842ff286166e ("Input: add support for HiDeep touchscreen")
Signed-off-by: Zhenao Chen <huocaijiasuo@gmail.com>
---
Changes in v4:
- Add Fixes tag as suggested by sashiko-bot review.
- Code unchanged from v3.

Changes in v3:
- Resend in plain text via a proper plain-text route; v2 was
  line-wrapped in transit, so the patch could not be applied
  as sent.
- Code unchanged from v2 (version/product_id 0444, update_fw
  0200, the latter as suggested by Dmitry).

 drivers/input/touchscreen/hideep.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/input/touchscreen/hideep.c b/drivers/input/touchscreen/hideep.c
index 9384657..7a7f64e 100644
--- a/drivers/input/touchscreen/hideep.c
+++ b/drivers/input/touchscreen/hideep.c
@@ -934,9 +934,9 @@ static ssize_t hideep_product_id_show(struct device *dev,
 	return sysfs_emit(buf, "%04x\n", be16_to_cpu(ts->dwz_info.product_id));
 }
 
-static DEVICE_ATTR(version, 0664, hideep_fw_version_show, NULL);
-static DEVICE_ATTR(product_id, 0664, hideep_product_id_show, NULL);
-static DEVICE_ATTR(update_fw, 0664, NULL, hideep_update_fw);
+static DEVICE_ATTR(version, 0444, hideep_fw_version_show, NULL);
+static DEVICE_ATTR(product_id, 0444, hideep_product_id_show, NULL);
+static DEVICE_ATTR(update_fw, 0200, NULL, hideep_update_fw);
 
 static struct attribute *hideep_ts_attrs[] = {
 	&dev_attr_version.attr,
-- 
2.43.0


