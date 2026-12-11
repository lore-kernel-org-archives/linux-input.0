Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957981;
	b=VMPA0vNB7gRMH+YSdRx2bR2neSHQF5bjNqtF1sFf7ldqt5Fhs7289bs1DEguiclcTvju
	 60D+e2y+IhcAW1LdXMU7e6opPQtP//SPo2ni49hjgKMMI5QTAUe7ZzU2jPzjj9ZIU/JrV
	 XCdc9rHO+cgGKji2I7CNaIe52dC2y6Kf+SLO2M2Fuhx9xLzvtVU1iJxMKijiU3xMw+8ua
	 G4FPMEPCwDdWnT7z0Qa0y3B19azV7X/j2KBe3rOmtmouFFPigIU9mCK4nq073tAehXPTn
	 Dw2C3nrPE2DT72Tewjddq0FiKx5AAYeOYbu/eynzMRw0/w6+QRW7C0M8Oty9IA2ykfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957981;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=iSg2LCXGGZTqG9Y1Gh1naU/C7D/w+AMzAedpmee0uOQ=;
	b=ZN/IEPNoX3Qoowy9j3WjuZNbIEwe7FP5G3MJLixLMvBky35Vi3ycO46Ize1fh8jV1mj9
	 69XuDdKViciB809Rz1EK0KNMMEeZ7WZYBa6tTNGKXmGENHJLDJ7rs1CvBC//DTJEirbHx
	 3x1Yxurag/ceL3FbVI8wBeWqOm+38jx+WDQYUlXxd5Fr8htohAHPknImO+LAVxPY3N006
	 GG89V+VdlB4ENwfwrFhynjZDqcWku0BwXPgWhQNKuVJtbQZmqtbYFH/dd6uZ2UaNWLXsa
	 MjBsEYOKimvtX7zqBdGi/rbmHZYPgxLnj4cxJIZ+S4VWt4RQAbqePygj3Vk/R7DW8YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vKFzbIq7;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41380606A325
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 02:59:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41380606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vKFzbIq7
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c52b17b9a08so4905966b.3
        for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 18:59:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796957980; x=1797562780; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iSg2LCXGGZTqG9Y1Gh1naU/C7D/w+AMzAedpmee0uOQ=;
        b=vKFzbIq7twk5cXqAfi2y9sM3mpCRHqrX/mN+6whG28f3EgJGkT42nl0tSTV/biTC14
         vX5xRkswEkYvkXFaQzpfw+SjK9yRL60H8qO6dLOwqhyn6eKusA0OKoJtueZ8v4toZi64
         sqdt06vQTRIPig6xeJjoNJ8Rwf7TpTM3k9i+WGImIQg8CHmsGM5RrUrLKhy9tJj3Q2lt
         Vc2egiSG7IYWoF52o/WukB6x8p8n/FDDR7Rqew4Bz0a3bObTnXMM8oLJ3X6+M+T0Cpmm
         +dA08qZukDIiV4lZ8JxasLvGuzW5HzG94okELNeUe3xzj5323RHr28p6jTSztHjz2BhE
         ObMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957980; x=1797562780;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iSg2LCXGGZTqG9Y1Gh1naU/C7D/w+AMzAedpmee0uOQ=;
        b=1Enwj+zk7w3qt2W/ee2/RIA1wEEL8t2Pz4u1bgKNgyRIM9JOg/isMPMRSmUBci/5Pc
         gMz01CwbmltsqjaQzxEXnylLJ3TJ0pdXZGRtGPTA347wSfGrNe1hRGWM5MMtHpUxjYMx
         afHH2CUraoBkNu/ELsM00/kNeei0JRXJc8dSxP8yKDgCqqoPysgYJJ+/7Vy3yGRyjmwT
         VAfM8FMgk8y2cGI5CEQI3jGATFY4ioTPYmwUM3eVIljYZzqIFrV67WoU4EXdTPPff5cY
         jflQ7qBbx7YAWD6erv+iTNgDYzkxo6mmrQQSW9xhB/w2Y/X6Kqw/QWgU49zazFOmqdvJ
         ZPBA==
X-Forwarded-Encrypted: i=1; AL+hErGEOoTsu+G830rjHgRRsLbkzo79O9PrqfEqZo9n6bLERk1Gw8WmAWocXNLXX0UjoHdCY9YF3Gi5MrRhag==@vger.kernel.org
X-Gm-Message-State: AB4q+uFt1vDJoj9PXaehQfTl+Q8q3TvCBS4QmrIWqZ++f8stDCvZMBuk
	hVBHC0K+ip/xiztlN8r24g+yLMuI1oUFuuvhMzlCaNJ94cHKpxWFUuZRcEkzMA==
X-Gm-Gg: AZFdTZdgGpMLg0OKICZHwu0+xWjwAOYWoxvkc9tVS4Ff8m+5emlSrQITEZSzJPwmdjG
	Mq/K2Zd8S/1YBFTPdwUfrn4oDFKgpp9+q9cIlRtZxnzx9Lrbjw53n8dAS56wWoy3o63QpLJYaiO
	Ag7zHcvZfTt51Mk6J2NztHb0rCb+pLQzwoauobcLgeb212xaF1AGOQ1qRyzsYSKGAn5WcOi0lU2
	KaBZ8rZiSZR7Y2vhgxAAwGZoM8wtq+TMLixC13LXArHD4kifV+R16uq+2yZS1zE3qXjG5sHzahO
	HiajoSFtRHU2ycD9K1pudbJpQnVukf5n5WHKpu93sKlMAwIbW8YQWyV+PZdBwe4mx2GvSuVyxOJ
	CUdUUlItN386z4Ip8GnjltR+oXs/N5ZULf25tHS4BSI842cjKQZRgYBfEgENArh1qLsWtUiRNKA
	Mf0nF1fWwTDLghDhGgSmZ9dAlTkjOZK9wMeUXloe+zm9I9hczOemBl9Z+sTKmcl0ed8MhQyu19i
	oi1TLjCJZaxkrGEHdQzG8ppp9/L/vOu8OuW9575rauhfXF+FPbF3a7ELL0N2OtL0J8jdYnEBMdV
	Xaa+q4sE2BBMxt6KQA6GD5SRDwodiAHEpj42rimFFKEAvbodoBBURT6xeeKFOZiU5uZ8fREY3fi
	/UfHp4F0=
X-Received: by 2002:a17:906:b749:b0:c40:5ee3:8694 with SMTP id a640c23a62f3a-c55d2205a45mr49500366b.4.1796957979401;
        Thu, 10 Dec 2026 18:59:39 -0800 (PST)
Received: from laptok.lan (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36767766b.49.2026.12.10.18.59.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:59:39 -0800 (PST)
From: =?UTF-8?q?Tomasz=20Paku=C5=82a?= <tomasz.pakula.oficjalny@gmail.com>
To: jikos@kernel.org
Cc: oleg@makarenk.ooo,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	tomasz.pakula.oficjalny@gmail.com,
	yfzhang23@stu.pku.edu.cn,
	me@cherr.cc,
	info@w-valzelli.dev,
	alessandroturnaturi@libero.it,
	lemon.xah@gmail.com
Subject: [PATCH 12/44] HID: pidff: List all missing required reports
Date: Fri, 11 Dec 2026 03:58:45 +0100
Message-ID: <20261211025917.2662277-13-tomasz.pakula.oficjalny@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211025917.2662277-1-tomasz.pakula.oficjalny@gmail.com>
References: <20261211025917.2662277-1-tomasz.pakula.oficjalny@gmail.com>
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

When working with a broken descriptor, the driver only notified about
the first encountered missing report from pidff_reports (gated by
PID_REQUIRED_REPORTS).

This lets the loop complete the full check to list all the missing
reports which are required to operate a basic PID device.

Change from debug to error as this prevents the driver from
initializing, and errors out pidff_init_with_quirks.

Report missing reports in hex. There's no reason to use decimal as hex
is used in PID documentation and descriptor parsers.

Signed-off-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
---
 drivers/hid/usbhid/hid-pidff.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidff.c
index fd0675d58acf..f3e65b865c55 100644
--- a/drivers/hid/usbhid/hid-pidff.c
+++ b/drivers/hid/usbhid/hid-pidff.c
@@ -1192,14 +1192,16 @@ static void pidff_find_reports(struct hid_device *hid, int report_type,
  */
 static bool pidff_reports_ok(struct pidff_device *pidff)
 {
+	bool ret = true;
+
 	for (int i = 0; i < PID_REQUIRED_REPORTS; i++) {
 		if (!pidff->reports[i]) {
-			hid_dbg(pidff->hid, "%d missing\n", i);
-			return false;
+			hid_err(pidff->hid, "report 0x%02x missing\n", i);
+			ret = false;
 		}
 	}
 
-	return true;
+	return ret;
 }
 
 /*
@@ -1561,7 +1563,7 @@ int hid_pidff_init_with_quirks(struct hid_device *hid, u32 initial_quirks)
 	pidff_find_reports(hid, HID_FEATURE_REPORT, pidff);
 
 	if (!pidff_reports_ok(pidff)) {
-		hid_dbg(hid, "reports not ok, aborting\n");
+		hid_err(hid, "reports not ok, aborting\n");
 		error = -ENODEV;
 		goto fail;
 	}
-- 
2.56.1

