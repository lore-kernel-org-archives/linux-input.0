Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292318;
	b=UndpS1YHfTqJJBq5z1D5r6uwq7Bea1m4cI/tN53/nNxm3My5Xc5fI6k+pBmD3S237zU/
	 WZu4xU2hbJsp7WHV27cgLKgVn2zkhgsstn3Ou321Mb8uCdKLsa2hiJTw/QSBFFUtUs/jN
	 kVi+xdxMGlNJLvL0atUxynCgFNVLpswlg2nIe0RvC4pOFNlF6cnxtmmXK+zjsZGaElAyZ
	 nC9Gfb5PhsY3+eCFvO1SfezHA+zUAQ34KYQe4LPmk6qecd/vHKii4tKWQm/CKoULbl2A6
	 H8wpaI3geESofvDf/BMmkChJEzIVNIvSikGIjSyOZcy58DYvstdOJ/fXvRAq4Ppg2mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292318;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=pppocrnLd++VVcppvG7doTgz/7iQDYPdaVRbfD0R71w=;
	b=mzXqfcNqrItyLrM9/6T53xzLvnwJGSrZFbfpNLZCJ7WLigbHy546QZRJXHNF33hRgTNt
	 XC6F5WT10ZS7+H1OPSdYg6lyVbl9vPaw1AZEKw5ExuqoKICd6ltea3s6edfx+aI7QhLCM
	 RyFCR0qX8v1GRvKjSSpt2dL6+p+5s74tkpPaN50ZXEfOGx0BfRJ4okpR5Gia0+2ZYMnf1
	 EGrRVryOGCDVaLnEPbtCz4sYSnIuv604JTWo2Oj9IZiPVAxCfeAuUuhDE/JWyaSTsLH9T
	 YFF7Jr/QUzlbIVIqOZy2xOrYio3rX7OXoQLSRUGojQm/aZlx9iPSKV1Io6olnXdtvzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="cWAAizR/";
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D93DC606A33B
	for <linux-input@vger.kernel.org>; Mon, 14 Dec 2026 23:51:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D93DC606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=cWAAizR/
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8e1602a5d15so58143b3a.2
        for <linux-input@vger.kernel.org>; Mon, 14 Dec 2026 15:51:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797292317; x=1797897117; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pppocrnLd++VVcppvG7doTgz/7iQDYPdaVRbfD0R71w=;
        b=cWAAizR/ML/I4C8E8XwRnS047AKWqJc9hjJuOCaChgea8KEZA+liEIYMb7KgMILmeu
         vEKmlcHFu1p9HciD9q4P0OufJ0lDRnBBN4rLYxF14bMA/28LT6/LVAsipdBQvxs85PkF
         SmzFIKTuyMmVSjd/QxwRNIZeOkL3pVXZoI/PWIgVD4Jaf5Iw7ME6i36KP8j/W/Xyic99
         /YX/+VHB6ud32wuBjEE/N2AgdMk8XTUlD8CUnnZnydwuUnZWfdADFv18e98+bIaZqkO8
         XVWKJWRmoOJDNnFz/gtO0mqBOOuwT8Kbvn/HEY6B88Sye58ewl1MJxsGJceL+h3MJsEF
         KOag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797292317; x=1797897117;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pppocrnLd++VVcppvG7doTgz/7iQDYPdaVRbfD0R71w=;
        b=l/saeB/8fhqMnPw3WnIDcF6gl5KEiQUzI5ekUmZ+//91hsxU0vZXey56j3JUh46L9B
         4nzjnEE+dm6zSZYFFQuFk6T2jZN9IshoBlnCTGTwWDLzNetO1lMaZ/ieJMSlXiQw7OdN
         AnEdUB9NYEkP2Hg+x3Oin94u+TBo9Ub6cm7SpoST8QVo4B0FWIEGE9aEV1QZvH5+CA0C
         I0i8M9A8MoS0Usf1vUp3r0Bw4BeFd6RoTI+gatyT5uo6FppKqEc8SA/jD/gorR2KUSEb
         zKphr86u5l4SCPZ/JN3UDoEoqRdLtg4viUCm0sCe8tro7hNs8e2nQkgMEUp1TtIrsNVb
         oy/g==
X-Forwarded-Encrypted: i=1; AL+hErFX+h3NSu58IIspNIWvFn3vKjFeTdHl1Nve/F9YzJpcGTWDF9flN8kHOxONot2qufPSBYKf77ieWUcDwg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFbXdKQaEyoWz8itXasHRyq/yGMjK5BlzXcs+ry6zX237x0QieJ
	pwg1VP6+0p/OlchV+NPCIJO6WW5OaTulw2jWFd2EsGmt40lOjgKIf+sgBgEiW5qLPSs=
X-Gm-Gg: AZFdTZd0Lz2vN3RJiZ1G4ksVq0h/+j1goW75ioah+m25a27uWyMpJg4qlwnFlWSU188
	2VYB9bRe1P1asDPXkHP65YvHJM7bTzY1qNHBXcjVtlEmWimoBmnsuwVfHx682OCUyr3s8i32NOe
	hgdrMYMxc0Ncv+X4foXekQrwsSjWy+8p1VStvgV9Gh2FGkB2b35+Wa+UJikLl3YRCKDyPqA8yPn
	1lROdELRLXt+JfHm6zyHN4m/r3EOAKRJirSVAdt/2Pf25ebkXMj1r+NSjBGlY34kipahfNJhZ/n
	zhEmMt7rGwqd5JEwqPf8Qv+u3EouhvJ4Cv4F547ZBc1WJHM2vn7mNVoGK3OrxlRWT+6bywoQ2Hz
	c+dlNw6B5m0M9KfNhmQFDDdlc0I4gbUrzrIhEmmo7pmgwB1isrJRVIvktgIMp1GziMcuW4lUBHG
	hxBhtUWBHjShbWbEyjsxkaUh03BJ6AyVOt9LQHyAIAVhcW9ox4biceBh0ZWUceQXHAtSDmdlEiP
	PMq+38wZKPtkSowsuv8Dy9MTcv5hOKfZpi/W0f5TqzNngfPQ6uS0AR3L/gHqsS0ldKCecWaac+l
	kaxEwxf32QAKr9UDC7IdmVe3iGXtkB4BaENj09j88SSPsCsIPvbrS9lKnA+vSYRGTgpqcfAE+XJ
	5i7dc36/WVziaBQepFl32df5QwPsgWNzi6phsJZntXVlaD7Jf
X-Received: by 2002:a05:6a00:1886:b0:8df:a2ac:69d0 with SMTP id d2e1a72fcca58-8ef4f6eca4dmr261338b3a.31.1797292317248;
        Mon, 14 Dec 2026 15:51:57 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef620fd3b9sm119811b3a.48.2026.12.14.15.51.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:51:56 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Date: Mon, 14 Dec 2026 16:51:54 -0700
Subject: [PATCH 4/4] HID: hidraw: don't wait for read_mutex for IOCB_NOWAIT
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-nowait-hid-fixes-v1-4-a27ed949ab58@kernel.dk>
References: <20261214-nowait-hid-fixes-v1-0-a27ed949ab58@kernel.dk>
In-Reply-To: <20261214-nowait-hid-fixes-v1-0-a27ed949ab58@kernel.dk>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
Cc: Jens Axboe <axboe@kernel.dk>, linux-input@vger.kernel.org
X-Mailer: b4 0.15.2

read_mutex is held over the copy of a report to userspace, which can
fault. Fail an IOCB_NOWAIT read with -EAGAIN if it's held, and wake the
waitqueue when it's dropped with reports left, as poll doesn't know
about the mutex.

Fixes: cdda2ee22fa5 ("HID: hidraw: convert read to read_iter")
Cc: Jiri Kosina <jikos@kernel.org>
Cc: Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 drivers/hid/hidraw.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/hid/hidraw.c b/drivers/hid/hidraw.c
index b0084a255adf..309bfd9b132d 100644
--- a/drivers/hid/hidraw.c
+++ b/drivers/hid/hidraw.c
@@ -59,7 +59,11 @@ static ssize_t hidraw_read_report(struct kiocb *iocb, struct iov_iter *to)
 	if (!count)
 		return 0;
 
-	mutex_lock(&list->read_mutex);
+	/* held over the copy to userspace, which can fault */
+	if (!(iocb->ki_flags & IOCB_NOWAIT))
+		mutex_lock(&list->read_mutex);
+	else if (!mutex_trylock(&list->read_mutex))
+		return -EAGAIN;
 
 	while (ret == 0) {
 		/* nothing to wait for, so no signal check either */
@@ -111,6 +115,9 @@ static ssize_t hidraw_read_report(struct kiocb *iocb, struct iov_iter *to)
 	}
 out:
 	mutex_unlock(&list->read_mutex);
+	/* wake readers that failed the trylock, poll can't see the mutex */
+	if (list->head != list->tail)
+		wake_up_interruptible(&list->hidraw->wait);
 	return ret;
 }
 

-- 
2.55.0

