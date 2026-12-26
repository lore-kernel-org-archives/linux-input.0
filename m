Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798305762;
	b=jMwfGF51k4kKdHiNU7JoAjZfW9paw8UjsMPXXcpvvEoa+kX0FBP32D3FfvloDMRoK6/Q
	 UHzmJcwvTEwnU95rUFktXqJgQ1lGiru3I3uXIPdo+qe85WOIxY6q92BVIu2oOi5TlMiZ5
	 v39d4eJDKyXfQ6uVPu5RqOjJIY5phal6Up/eLw7Dgm1fmRs5eVSZAWtYJKP7jccARqcsh
	 AKkzbKu/2vmyETbVX+ZO1ZB/zr7vvK4GXBPzg0qFcXopc6Gaepoi4KbV/fmePAf3f41ui
	 lSR8LnRfnBP+AvdYrJro0Kllh2RXj5b5R1nfD+mAfNImEykymb1BaCED0PivYI6N5xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798305762;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=hD7rrOl2+v8Cmdre5zOrX7BhJKJncxEaq92irx1c8iY=;
	b=aNZm2476C53/UmhG0B+KNAN9xWxsIXcLBfGuNoJzfS500HgWS3fdRIhtYjeDYydhzjGv
	 T5S9ud7Sj0ZyZSyDmUT49fZJLdtf+0pL4hel0NB5Pq56kerlndtVzGka7yWLA11KsG5Yj
	 w7LUMp/v1FUFBvV+mdNGmbc2Sau1ZzQxXGcVkyBKkYNFxCJG72H0t6hbXUcKl2AkfPol7
	 wCf9c142561x8QpqyI8oBPKgIWeosez8bmD+ZueRGVUItv8ZpHH+qKzlFUxJjE+EumFcw
	 OLpm+Pr4JLPu4oi9uo3q43MjOuVVRXkc9BnBUBBT8thp8DXlBh4SqKExKZGY4HImk2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N6Le9dQc;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E6FD606A31A
	for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 17:22:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E6FD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N6Le9dQc
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38d1f92f073so1529510eec.1
        for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 09:22:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798305761; x=1798910561; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hD7rrOl2+v8Cmdre5zOrX7BhJKJncxEaq92irx1c8iY=;
        b=N6Le9dQcbOByFJm6Xk9dVG8XkAefv2LdL7RhAOhd0qyceChLowfDz2SwRkYCIvIkjD
         zJVAgi+u9r3QWnNc238mt2iSGsxnTor9g9+vW4CxjPB3NzQDduYxmIdMz1FKhZmSqCUA
         j7/v7HEjZ1H/xLqDW2CQe0nKa/4oJ4B7ET/FQ3qvcbmTL5IYMaI7vH4+ilgqXvHiGjDW
         LCf5fCYETD3xGYYVEI13cvl0mhLt2S8W8NjyIpNCn13qHH1jExQTaQbq1YU2sXBUEOdR
         RY2WD0056rybqOcrvLJtMnb+x+Vp/BycVxHgevc/poisIM43Kt8MC/jih5wGDSRH8SyO
         ehRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798305761; x=1798910561;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hD7rrOl2+v8Cmdre5zOrX7BhJKJncxEaq92irx1c8iY=;
        b=tvQgxoRkORJBSJRR834rJoZypk6MsoENJxqziH58Cb8riDANfmTyHLass5ZWHVGSaa
         vHU1jsuE15/11FG+vJs1+Eveyjnfu0bTB4DJLCZE4K1CWjEYH6EOWoUW9TTyE98mvodH
         dTEn8X+cA0JA9uxvRKT1SLLJvIvlB+QVPYSQ9hf8OmqV5TfuOHO/ZgIRmFMcmYSKXhve
         61oG0l0xpohkTmgtLB2pnhohftsic9ZwmSplp8G+R6gmMkvXNqXyaznZyy1zqLBL8Re7
         Nn96VmBHFF7pWs4oj5hutzy8JY3o5PbTnxyHC8sRsjoiZdzU2Jqiu8x+57Bw9VSHQ/Io
         3KNw==
X-Gm-Message-State: AB4q+uFtKANE3nB8JbbTrOyO3ibuxdMF7BMSpx6aROkJRMhTMxhJcfu9
	cz4t8g41WiXo64O9KZoILz5xyNhrkl+qCBYCLFVwsQ0t8qjvldwYsML2VzkkG/Gu
X-Gm-Gg: AZFdTZfnZDLbw9aub6ElnJJ99GAGk7S+54ET0IE5HHME3Xmxdv/6o1/Zh+GBiA/Pg/9
	CRHaaO82l+L/ZusZ5lMKMk8AGrrqgwKykFQLoR76ocbqYn5BGdRpC2FbMuP2OvIetxptNCMy37y
	qhML9QOZn4pnaEevlPbb2NjtSZkmIuBTqJgEaI1tf4pJy0UV/rmLy7s00DVpKJQF4TC29u62cPS
	hMJ7BOmR/xhmJQI8clfKEIXWZCOE/7JwDRGoIhKfzb3UeSWVUzt91pvEHIpHK6lr4zyrcKAPeFw
	T3T2bW8wfl8x4MLoFpwhQSgCaSgvR4qm1uSrr946wYma5Z9jAJD9Sb/yXYxxSp2YC4QIpk+iK12
	i3axR7+taJyZYxtnCiaWuDEHsTGakxlbn8/1c1YqgLDqA8E4T/pS/TriKLjNqILOUoQ1nRogAGI
	2EoD9wUQ0Nk9VX1YMBMk75vB2I9WhU8MN+5O3sPNcCy4ZsQEVh81ScRtQUTo9+swMCcalhpAkUG
	n3ViE5i8o687ZQiL9B1jyIqT1JLltb1PYB78mG02IB4Q5xsqlapbESXygIzqG+5XZ+IUyO1IlXQ
	C7V1QiSRaA78dbksfLPRmdfl8b/Xjn0NV8/wpWzfoZtQeJyUfkLRjodqBpkVtgySx9HgHPGkFaF
	4Dd3stVLD8jbEQIXw3b1W32ZjblPrw2A9Vs94CO6HShuYiFBk9Q==
X-Received: by 2002:a05:7301:4206:b0:386:a75c:4a78 with SMTP id 5a478bee46e88-38ad4b287d2mr17776269eec.15.1798305760663;
        Sat, 26 Dec 2026 09:22:40 -0800 (PST)
Received: from localhost.localdomain ([2405:201:301c:f8cd:550c:e6fd:8f14:e269])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d372e570esm12669918eec.21.2026.12.26.09.22.38
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 09:22:40 -0800 (PST)
From: Aryan Sinha <sinha.aryan03@gmail.com>
To: linux-input@vger.kernel.org
Cc: Aryan Sinha <sinha.aryan03@gmail.com>,
	Nikolas Koesling <nikolas@koesling.info>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Subject: [PATCH v4] HID: pulsar: print errors with %pe
Date: Sat, 26 Dec 2026 22:52:23 +0530
Message-ID: <20261226172234.4666-1-sinha.aryan03@gmail.com>
X-Mailer: git-send-email 2.46.0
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

%pe prints the symbolic errno, which is easier to read in a log than the
raw number. Convert every print in the driver that logs an errno so they
all report the same way.

The prints that log data bytes, battery readings or a byte count are left
on %d, those are not error values.

Reviewed-by: Nikolas Koesling <nikolas@koesling.info>
Signed-off-by: Aryan Sinha <sinha.aryan03@gmail.com>
---

Notes:
    v4:
      - rebased on next-20261221, v3 was not applying after the Akko mouse
        support got merged
      - that series also added one new error print in exec_cmd(), converted
        that also. Rest is same as v3, so I have kept the Reviewed-by of
        Nikolas. Please tell me if that is not ok.
    v3: https://lore.kernel.org/all/20261107162419.9051-1-sinha.aryan03@gmail.com/
      - move changelog below as requested by Nikolas
    v2: https://lore.kernel.org/all/20261106083419.29334-1-sinha.aryan03@gmail.com/
      - convert the remaining errno prints too, not just the battery one
    v1: https://lore.kernel.org/all/20261104150055.33028-1-sinha.aryan03@gmail.com/

 drivers/hid/hid-pulsar.c | 31 ++++++++++++++++---------------
 1 file changed, 16 insertions(+), 15 deletions(-)

diff --git a/drivers/hid/hid-pulsar.c b/drivers/hid/hid-pulsar.c
index aaacc0550..32ddf3c48 100644
--- a/drivers/hid/hid-pulsar.c
+++ b/drivers/hid/hid-pulsar.c
@@ -156,8 +156,8 @@ static int exec_cmd(struct pulsar_data *drvdata, const u8 *payload,
 
 	ret = hid_hw_power(hdev, PM_HINT_FULLON);
 	if (ret < 0) {
-		hid_err(hdev, "failed to power device for command 0x%02x: %d\n",
-			payload[1], ret);
+		hid_err(hdev, "failed to power device for command 0x%02x: %pe\n",
+			payload[1], ERR_PTR(ret));
 		goto out_unlock;
 	}
 
@@ -172,8 +172,8 @@ static int exec_cmd(struct pulsar_data *drvdata, const u8 *payload,
 		spin_lock_irqsave(&drvdata->raw_event_lock, flags);
 		drvdata->pending_event = CMD_NONE;
 		spin_unlock_irqrestore(&drvdata->raw_event_lock, flags);
-		hid_err(hdev, "failed to send command 0x%02x: %d\n",
-			payload[1], ret);
+		hid_err(hdev, "failed to send command 0x%02x: %pe\n",
+			payload[1], ERR_PTR(ret));
 		goto out_power;
 	}
 
@@ -307,8 +307,8 @@ static int read_power(struct pulsar_data *drvdata)
 		if (status < 0) {
 			ret = status;
 			hid_err(drvdata->hdev,
-				"%s: failed to read status: %d\n",
-				__func__, ret);
+				"%s: failed to read status: %pe\n",
+				__func__, ERR_PTR(ret));
 			goto unlock;
 		}
 
@@ -332,8 +332,8 @@ static int read_power(struct pulsar_data *drvdata)
 
 	ret = exec_cmd(drvdata, payload, response, CMD_TIMEOUT_MSEC);
 	if (ret < 0) {
-		hid_err(drvdata->hdev, "%s: failed to read power: %d\n",
-			__func__, ret);
+		hid_err(drvdata->hdev, "%s: failed to read power: %pe\n",
+			__func__, ERR_PTR(ret));
 		goto unlock;
 	}
 
@@ -425,8 +425,8 @@ static void power_uevent_work_handler(struct work_struct *work)
 
 	ret = read_power(drvdata);
 	if (ret < 0) {
-		hid_err(drvdata->hdev, "%s: failed to read power: %d\n",
-			__func__, ret);
+		hid_err(drvdata->hdev, "%s: failed to read power: %pe\n",
+			__func__, ERR_PTR(ret));
 		return;
 	}
 
@@ -598,10 +598,11 @@ static void pulsar_init_work(struct work_struct *work)
 	}
 	if (ret < 0) {
 		if (drvdata->type == TYPE_PULSAR) {
-			hid_err(hdev, "failed to read device info: %d\n", ret);
+			hid_err(hdev, "failed to read device info: %pe\n",
+				ERR_PTR(ret));
 			return;
 		}
-		hid_dbg(hdev, "failed to read device info: %d\n", ret);
+		hid_dbg(hdev, "failed to read device info: %pe\n", ERR_PTR(ret));
 		snprintf(drvdata->battery.model,
 			 sizeof(drvdata->battery.model), "%s", hdev->name);
 		goto register_battery;
@@ -629,8 +630,8 @@ register_battery:
 	    devm_power_supply_register(&hdev->dev, &drvdata->battery.desc,
 				       &psy_cfg);
 	if (IS_ERR(drvdata->battery.ps)) {
-		hid_err(hdev, "failed to register battery: %ld\n",
-			PTR_ERR(drvdata->battery.ps));
+		hid_err(hdev, "failed to register battery: %pe\n",
+			drvdata->battery.ps);
 		drvdata->battery.ps = NULL;
 		return;
 	}
@@ -653,7 +654,7 @@ static int pulsar_probe(struct hid_device *hdev, const struct hid_device_id *id)
 
 	ret = hid_parse(hdev);
 	if (ret < 0) {
-		hid_err(hdev, "hid_parse failed: %d\n", ret);
+		hid_err(hdev, "hid_parse failed: %pe\n", ERR_PTR(ret));
 		return ret;
 	}
 
-- 
2.46.0

