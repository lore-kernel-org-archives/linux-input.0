Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798228846;
	b=YuwCgPuA7tkVmvFU8Z3VUkfOx5BAGsuhzb3eVsjRwm7wVehABaD8HnMAcn1FdFtwCy8d
	 2jqgV3nZ0oE1TJgoHBpsb7iFK+iLE/xX5bVS/DGU5qiCosHvaOi5MRejOBvQFhD4pshGE
	 iqVee5kNRjxpf0QqJR63grvyOKGeuZ0WKSIDTCPKsxldfzB44SpkCkAk0ChcJibQTVWsh
	 OTKWwVfoHwBNxM34RCrGqbFk6AO9XBCKm5zy3RA+DUCWfPEquwedAYhJQrtNSqU0KNXZn
	 G89NUOnpLYWQPHtSybVxD8mM/fi7A/3KvhH5kGde2MIID8/Z1iI1f3R2N7WEnozSckg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798228846;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=9ph1qzxywWNGFQ8jJGEpjbsILHb4rQbcCwPTi4Iiw/Y=;
	b=PS5vRx4wk6yx1+x7DsdalM/VW6bK92neqA3sJR1b4TP+RCNyFtRZXqfh3cqg23weJcxD
	 a72zObgbldtv9X3nNJu9Cie3TDYvBOl12i6Yb2FbaPkEkpWBlpK2X1T1fJ7xMt5PQJtsr
	 rIHWjgMxYQu4v1YZWBaZNautmZNiKmsmjtLNBQJO/wjb4TYTgfXwxFm00LXA5XJ5rDdRZ
	 QxtxVCQhNxiPfpxtTntHwEbwMI3CUlkQswwzaaCIpA2g5Z1zm1gqMeJf0w5Wu9fx+d9Bo
	 J25TQysAIWr7FAVfNed0F0ifUSXXiH2PEPefaUeMjxDkbpZy5uQT9kvz2iy5liRiUhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P4mmU3YW;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E3E5606A31F
	for <linux-input@vger.kernel.org>; Fri, 25 Dec 2026 20:00:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E3E5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P4mmU3YW
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38abd922fc3so5713630eec.0
        for <linux-input@vger.kernel.org>; Fri, 25 Dec 2026 12:00:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798228846; x=1798833646; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9ph1qzxywWNGFQ8jJGEpjbsILHb4rQbcCwPTi4Iiw/Y=;
        b=P4mmU3YWWkjeYt+DLG+ULxrycBZeb+Ux3+eWcnXK95ZOgx2F6PrJmjc10sxaO7B28A
         23hGmKXzLSnn1Lb4cynYq/h+6pJE1EsJ4sSGDxLyacvbBBmXaay5TfcFY0j8ZW7yQ2oq
         dL1hJfjxQo0YeuD3IqzkfhD9JGJMSkKeYqTq/OYsWQRVdPT2s/oWIz6l+FGtoNDuqjL9
         BR+z+i2+FXzquaJTeQbdX4kxzbKsk9E4Y+DZ/P98/+H8lgqwk2GetS2TMQs7OWh0Vqb2
         NwQFXZqBjeOujXHolYHYZHp+iEYCAKzK0P5dpJ2o70ZpMeILUd3e0xZPFSxUnL4IHz8D
         z0DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798228846; x=1798833646;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9ph1qzxywWNGFQ8jJGEpjbsILHb4rQbcCwPTi4Iiw/Y=;
        b=b6fIOivPA+9hxhImVw656grX1gxk8cD0a4JG7NvCk15MSNiT6f5+QEZvrRjKoN7hFf
         Jvz1W9rjamPSuEfgtdp4FViJjQK8QwruCEQMM+lTuKbrMfsLzy9lzNfJGRCTBurAkDNf
         kUmg72jl4D9xQpTG8Ejzm/Ms6NPbIu1E0pncn1ZxSfsyz4UO7fLMR9ivQLY9OzmXeF3f
         oIjV0PtIhviEldTOkq1AefMURjMOCsXtl4az0trXeco/3wYiB85ju6KwbVSnzEJTZWVg
         dSSZvbBsXqRZgtRa6ohHIl6qkX3JnYSsUC0UKzX98YEB7GCNw9Sg97WvMRAXvCJzia8g
         wqQw==
X-Gm-Message-State: AB4q+uE9GnL8bLGqm/34wfTz83TxUVxNE6km0lmy5WMoWW1SUrIRpK0U
	o2ZGGUs7HropaMa76ycA6JMMqoBj3/lfbA5lRTM7NTjcaMUwR39wE4RYRWXy5LsUMeE=
X-Gm-Gg: AZFdTZcSTuiKBdlcbI70eCp0I3FioqK/Lx1GixkIj32KNAh6HtHeuIw91UZTn1wuXvI
	9dnMdD1eEMTwCh9tKGEp/38cVy+kN7RghdhoaG593gZPTWdYN8pRr0YdBoTpQXNS2LuvHwsPzmV
	5yi1sdinxt+DwFsrxG6ibGlJDZM/u56a0FF8QDBmFHWpuCIpP37Q5xvh6tr/dtdlLb61h4kV6SW
	gxAj8jSWIkBXcHlz669Jl2cNKQU4f5bEg8Xgug8/01olriNzl8xlaRbYZpwrfvSkG0c7eRf6VL2
	T4zAjTg2RTmhQQIYHGCD0tJfq36w4yXxJ0EAL4HipbkF/tZMLToq5Ix7NzrZ9BeBEHoDUODp0Jl
	nc7bA5hhhGjVgFYBrdldHKbMZhOTkZSE8sU3VuBgu7pUDhObCQXAPiKe6S0m6dLvCttXjmQzgTE
	Bkmxt7vwxqUqOYzLeBpOMXTR9PqeZZwcL7MMVcvyoWNMJajrQ5e/P6lszxdR5onxAZ09V8M7GC2
	gg2tTcIWjJSBgQny2E5/gGU7PzDnK4Fc6l3ZYoQbCrSzQAYbynfwKVM/6siOEbkumGvAp5XU/V0
	4MjhB1bSe631YbcMHFvpzQR1pmkJ6v00usFL
X-Received: by 2002:a05:7300:2d07:b0:38d:1698:8bd7 with SMTP id 5a478bee46e88-38d16989053mr11346141eec.23.1798228845570;
        Fri, 25 Dec 2026 12:00:45 -0800 (PST)
Received: from omarchy ([2a09:bac5:950:37d7::590:1])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d372e570esm3933428eec.21.2026.12.25.12.00.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 12:00:45 -0800 (PST)
From: Arthur Iarley Nascimento do Carmo <arthuriarleydev@gmail.com>
To: Nikolas Koesling <nikolas@koesling.info>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	Arthur Iarley Nascimento do Carmo <arthuriarleydev@gmail.com>
Subject: [PATCH] HID: pulsar: treat power read timeout as unavailable
Date: Fri, 25 Dec 2026 17:00:32 -0300
Message-ID: <20261225200032.337072-1-arthuriarleydev@gmail.com>
X-Mailer: git-send-email 2.56.1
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

When querying battery properties over a wireless dongle (observed on a
Compx VXE NordicMouse 1K Dongle, 3554:f58a), exec_cmd() for CMD_POWER
can time out (-ETIMEDOUT) if the mouse enters sleep or misses a packet
after CMD_STATUS succeeds.

Currently, read_power() jumps to unlock without updating last_status,
available, or refresh. As a result, every subsequent power_supply
property read from userspace (such as UPower reading present, online,
status, and capacity) re-triggers another 100 ms blocking timeout and
floods dmesg with both hid_err() and power_supply core errors.

Handle -ETIMEDOUT in read_power() the same way as an unavailable status:
mark the battery unavailable, update last_status to engage the existing
MAX_UNAVAIL_AGE_NS backoff, clear refresh, log at debug level, and
return 0.

Signed-off-by: Arthur Iarley Nascimento do Carmo <arthuriarleydev@gmail.com>
---
 drivers/hid/hid-pulsar.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/hid/hid-pulsar.c b/drivers/hid/hid-pulsar.c
index aaacc0550..d207a0726 100644
--- a/drivers/hid/hid-pulsar.c
+++ b/drivers/hid/hid-pulsar.c
@@ -331,6 +331,15 @@ static int read_power(struct pulsar_data *drvdata)
 	finalize_payload(payload, CMD_POWER);
 
 	ret = exec_cmd(drvdata, payload, response, CMD_TIMEOUT_MSEC);
+	if (ret == -ETIMEDOUT) {
+		hid_dbg(drvdata->hdev, "%s: timed out reading power\n",
+			__func__);
+		battery->available = false;
+		battery->last_status = now;
+		battery->refresh = false;
+		ret = 0;
+		goto unlock;
+	}
 	if (ret < 0) {
 		hid_err(drvdata->hdev, "%s: failed to read power: %d\n",
 			__func__, ret);
-- 
2.56.1

