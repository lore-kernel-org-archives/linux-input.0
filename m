Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798301098;
	b=0dW3aY8JO9vIYM8v61JFf4Zxb5CuG6fP/6mJxNK+Zxy0W99BXDlZsGSNb7m6Dadi97QK
	 4V2KTS2aDrZ4LKnXk4qQzs44A+ZTSv7l+5kdOLRbnZ3EEkCCmK10/k9AH9ZpwiOKghwaA
	 sjKWMEjPqAdo/BYEcWtYFyiWEJJlTMuOjjTX3eT4SOdh1jfAnWHRJIAlZPb2ObFVB/zkE
	 w2iVQGBKqpyWtOlIs34++pWjLl2IjNNYC8okbSK0mbLB5ta4I8TZP5uQQu0RypCixZyYK
	 xJmccf+ZoIjQv5/TCLQkB2BXYxChXoy5XX/eVNzA8VcfBRWSJEGRxgm5ONeqavP/Yqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798301098;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=VMoy+4u8rEVbMHPsvMAEwcVsWGpLYmvDfjT4OzRZcYA=;
	b=PiTRWIuXf9RZU0Qfkem10LimkhpFHvV/kZs8m4lGS/Wm1kFzyUCxodXNSEfWimBKvuBq
	 ieG2jxbS8wZB5Ui2zbTylQLlswi5rjmCKT6r7K3NUMm4ND1p7sTwA8mdz3jEtJOOf63cd
	 FULxbBlh9YEzHYeAG4RY0cZCSmt5obEQelXxWY2yqR1KjAAaG9IEOFqNbpLY3w2dkC6T6
	 V0e8C713Hl+Z3SLQmdOf1mwPL4BmAI0LiHjGqq5Z0RD5iNlx73u+ZwzhY9bz1HsN4lTL/
	 45NQTb8s2vBDcytWv7VLJqtMAYMvFDVuGQ4dwYGgvutJmb7sd3cINHPMWK3ZbbvmFvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zVmAqqQ6;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28DF7606A31A
	for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 16:04:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28DF7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zVmAqqQ6
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b9c2ca9474so1825431a91.0
        for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 08:04:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798301097; x=1798905897; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VMoy+4u8rEVbMHPsvMAEwcVsWGpLYmvDfjT4OzRZcYA=;
        b=zVmAqqQ6CGHLQTsW3Cqoa8liz2MHP2Tb5GwN7eRXN9HooCdlc0zlFaHuKir593jQMH
         B0yu72l8m/wNBN/ewHFBSbpkmKFNJBq71NAmxbUt8U2qJw7iyzQ5nDfQC/7cCd9Iqy9X
         ZVlRczwtFRvXzUbG717rqoLMUyInJUkTwkWp/Nh+YxBMTAVngbhkXGV1fRwi0NCMivwr
         fU+fO9Q1YknWbI57IhHlTjcTDG6VmGwwkB4gZmsuFiAg6KWZ7N+OeQ/TGmrHzJBQ1Nzu
         wqN0VjWTs+M8ZUO2gRb0B/goUsWpykzVv90PEfSfIVM3SgxWaBFBcZXdiIHutnuxN/Vq
         zz0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798301097; x=1798905897;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VMoy+4u8rEVbMHPsvMAEwcVsWGpLYmvDfjT4OzRZcYA=;
        b=bbahN6UROphth2ds5YOU4awGV5JJbxnT6EMHrBK4nLrf0IZWtGa27XTZIJeIS0kx48
         ZVcTsBSZMdHKt4JV00Jg0Bt4CPboxEgzL6whhvrxW3yiwGRIZBupoR1KLjkP5bZBtxbI
         nK2UOcMZDqJtehThw2FoQhJU60QytojkPZA5VMSK2JGU0S3jd54qFBtG+vo6oVn0Eb/O
         eodkjjfMgwoGk+01FkJ2WfLl/3/CZDWe97Qk6uqlLk7mzFiWeURXZLRNwbRLadkscVgA
         wG6GMJ9H3cApJVTrdzeBDaJBM8Sa+IEt/1kMUaae819gu+hInG8Lhr25JDqkQDTQ34zK
         Qecg==
X-Gm-Message-State: AB4q+uF77Y/XjhYJrj4XtgngesLlCYqUBc3nJJ0HvTrpVPQ0/ACnqjlP
	eoUXLo/Oi+wGIL8n9T52ecPyVyEna1QDWAfSp+QocZSIrkr6DjNj0S4wVYQOSA==
X-Gm-Gg: AZFdTZejT4NPH9CFdYyFKnuvDoMX4rXNBIiKvCbs2uckZFB/jsVBvnB6NZq1Fb7gsqd
	wAQhRnDzjmEhTUPhjL5trZtFMYbWdhqansbzh5vcVFmqMjbpwQmPocLCRzk/MX935khWIARtoKv
	46UJGHk2TDN3HhGSgzhZ7XXypYFc/1mHPIZmjw8sxLY3LD+To6IinK4eRvIRC8NOgP/x6Bk6bfC
	vteabYyxr1yTyAoc9wAs3KI6DQJfkGD2W5ndXAKiTiDvRvOo1w/DHj+qquQuJSLBZnNP9WMQW3y
	MDyOUDqXbyybXiR0hnuCohce/3idyxz68bohEnQCO8WKN2F2FcSGVUi8ws/WigFx1UA3OWi+frf
	JyfYeHAHj4HQYdSlojc+LweITdvxsVoHGG1GSFulMZ8FPkTQshNOtRWapjWYJeTYjBoq9ZJlV3s
	5i31UI70AvdN7bgKNl8OVJZnetfWaIOtmzGtq98zTlhyxOat+6w/se7LODC3dwMk5gO4Z21flTp
	ZalxHY/XdTiZrhU2oaDesw0H9v83SuvrgjzSyb+HbDfnyf2wLwXViexC2Rd2nqni+yA4IxDEZpe
	opicgfEEuR9QOdHzGdi4XprGgVeYasyczPL1w/DQaDgf+g==
X-Received: by 2002:a17:90b:1c09:b0:3b4:1877:8d35 with SMTP id 98e67ed59e1d1-3bbbb8dd542mr12090781a91.52.1798301097513;
        Sat, 26 Dec 2026 08:04:57 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6afb8aesm39055541a91.3.2026.12.26.08.04.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 08:04:57 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Jonathan Cameron <jic23@kernel.org>,
	Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] HID: sensor-hub: validate report size in sensor_hub_raw_event()
Date: Sat, 26 Dec 2026 23:04:50 +0700
Message-Id: <20261226160450.1223764-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

sensor_hub_raw_event() advances ptr across report fields using the
descriptor-computed size sz = (report_size * report_count) / 8 and
passes (ptr, sz) to memcpy(), kmemdup(), and callback->capture_sample()
without checking that sz bytes remain in raw_data. A short HID input
report therefore causes an out-of-bounds read past raw_data + size.

Track the remaining report bytes rem and abort before accessing ptr
(skipping callback->send_event() on a truncated report) if sz < 0 or
sz > rem.

Fixes: 401ca24fb34a ("HID: sensors: introduce sensor framework")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/hid/hid-sensor-hub.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/drivers/hid/hid-sensor-hub.c b/drivers/hid/hid-sensor-hub.c
index f3592df1a8db..38a2f6807a03 100644
--- a/drivers/hid/hid-sensor-hub.c
+++ b/drivers/hid/hid-sensor-hub.c
@@ -544,7 +544,7 @@ static int sensor_hub_raw_event(struct hid_device *hdev,
 {
 	int i;
 	u8 *ptr;
-	int sz;
+	int sz, rem;
 	struct sensor_hub_data *pdata = hid_get_drvdata(hdev);
 	unsigned long flags;
 	struct hid_sensor_hub_callbacks *callback = NULL;
@@ -560,9 +560,15 @@ static int sensor_hub_raw_event(struct hid_device *hdev,
 	if (report->type != HID_INPUT_REPORT)
 		return 1;
 
+	if (size <= 0)
+		return 1;
+
 	ptr = raw_data;
-	if (report->id)
+	rem = size;
+	if (report->id) {
 		ptr++; /* Skip report id */
+		rem--;
+	}
 
 	spin_lock_irqsave(&pdata->lock, flags);
 
@@ -574,6 +580,8 @@ static int sensor_hub_raw_event(struct hid_device *hdev,
 					report->field[i]->report_count)/8);
 		sz = (report->field[i]->report_size *
 					report->field[i]->report_count)/8;
+		if (sz < 0 || sz > rem)
+			goto err_unlock;
 		collection = &hdev->collection[
 				report->field[i]->usage->collection_index];
 		hid_dbg(hdev, "collection->usage %x\n",
@@ -586,6 +594,7 @@ static int sensor_hub_raw_event(struct hid_device *hdev,
 				&hsdev, &priv);
 		if (!callback) {
 			ptr += sz;
+			rem -= sz;
 			continue;
 		}
 		if (hsdev->pending.status && (hsdev->pending.attr_usage_id ==
@@ -628,10 +637,12 @@ static int sensor_hub_raw_event(struct hid_device *hdev,
 					callback->pdev);
 		}
 		ptr += sz;
+		rem -= sz;
 	}
 	if (callback && collection && callback->send_event)
 		callback->send_event(hsdev, collection->usage,
 				callback->pdev);
+err_unlock:
 	spin_unlock_irqrestore(&pdata->lock, flags);
 
 	return 1;
-- 
2.25.1

