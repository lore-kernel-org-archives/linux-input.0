Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797356390;
	b=xxkbKES4yv2N+uNtwNU0Us+IyF+8nxUubbR2Ods/+5r9qCuNmlyrTYQgDbA4/LaXmxDD
	 X4+ThkhMbdhnWsp2zrGMX4vvfg5a04Dn7rivTa0KOTrFaoDTrM8/8aN+4WKJFG0wfwzsK
	 nAt0rfi5kECFW9lQ/+Etve/C2EQQAx070mepB+rPTKf0YpWHnNeZM2mbHT4hNS8wwY1wm
	 rnT/GR5uTclRplr9dN+ec+zuXKeqpXEydq1q7lD2epif0ho5dXXE8Mcx0OSN34gJpRZEy
	 unjo2Z1K2xkAzXZkbBgfnbPybymE6LmsOvpeyVqLQ8d0AbRT9gRbXOzYCpEM4V67/Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797356390;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=5dEmplazky74au2Dtj3oPgrOLLbu3P4gZmChoTbLZHw=;
	b=RHSUYJpSggO99VYFY0Wxeh/q669R0j7tRpsuvraRUBhsubeIiQJocrdG+CZZdWR5qIkV
	 nUE6k459dWxIYpVLqkQyFV2OZN2ezEa8lEm/AIYv2D1TvsBxzsgQq8dOIh1LY+IFkKjur
	 FQuXvSpcEisHtVoA0T6tFba2xKYarqcrhDVpKnpaScMh1avdprsh1SBmP/cBsGyFiIYCv
	 M0UtG7h9GFgew612kByNyNghDvWh3Q8gJehQFfd9WEO7HjnBpItHNBy4M9jMfSsx/c6d9
	 qyMj74ezlS4KPwXw89OsI2bR3qg5FPg6WPP2jVFTb5B07giIO8d5elp2ySug+et73tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=s7JHMdaI;
	arc=none smtp.remote-ip=209.85.160.53
Received: from mail-oa1-f53.google.com (mail-oa1-f53.google.com [209.85.160.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83DD5606A31D
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 17:39:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83DD5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=s7JHMdaI
Received: by mail-oa1-f53.google.com with SMTP id 586e51a60fabf-48e2d5a69c4so521054fac.3
        for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 09:39:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797356389; x=1797961189; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5dEmplazky74au2Dtj3oPgrOLLbu3P4gZmChoTbLZHw=;
        b=s7JHMdaIwJ3qYC2hHTT+XhbbyF6pDuycKJXofxIOZJk8ANA1ENpumW27hkex20D/UX
         SocJ3YaCZqAdEfli77Arjz7eKPVajrKjm6d4qBcHKtXSTB1gYpEXPFm3tOcUw06+eMDz
         SEoxpqhrkTam5Lq/M+RYUeN2k/ITKCSXBW8Enzs95Rn+HUaiu6Az3QhBwKKGLf3BJ8Ha
         ciW/ZmSlrfy7ftHmoIFR8BWiVtulY5wFUedDUBqHmm+81sgLaOpIh4/d0paf0qQdWDYJ
         52fmC95TkVl8rMW1k8ehwMVeeQf6S8Eu6yeS/lUPHAyCvSjXDh5tF+JAspXnZFluJuEx
         LSgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797356389; x=1797961189;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5dEmplazky74au2Dtj3oPgrOLLbu3P4gZmChoTbLZHw=;
        b=kUQZXxzGHGDKyMFWeDNWIWLYe52HvVU+wKkftGxwH/vHRoK2ucFHsuO0WX7p4lvL8P
         J95vOEyTgFMeiRRgQZoSfSt1WU07o64csaQLh7yMGXwExlwh52v4ZyO8F7uc3djn8/C9
         DrxiJBMaFGpCjLd8cp6ua2NE53K/gNx468/YTVcVpFcIGU3c4oVfcq+l/Ztf2FwFmvL1
         TVb+hdMFxdoNfwqt27zQNxilYKMw51y/1CBBGZGsZnKmNO3EdKLx/oUFgOuWOJYmmAdQ
         jrXA9jG96H4yYSQ3i4dHERtkLo95kWlNV2UmWgp1IwiFoe6i9YBjdYHFxrGcmyWdtWLL
         UY6w==
X-Gm-Message-State: AB4q+uGoSbwUwXrhb71bIe9ryrIk3tTzGJV2rIxBZP9Tne/BELGQFHmT
	plY/dqZzFcnA41deTqz/vYNqMkAm1pmec43tuprirEm6GrHbv+RJ2H4gBNYJ2ZboC6I=
X-Gm-Gg: AZFdTZcoGVD4qqFL8sKBonPGzMpTRAKyPxeHDBZ676QtDI+ph2gBE+jnYPu6/vuniLJ
	OTzqW1WaBVkZ3dynxyRC++yTI9B+9rHFN71lbo2/OXU+qmlAo0oZiA6fUuPohLiWW6byqfaTars
	gNUCgp2DgQ3DkhjwPeJ0tKqBvHGS8jYD+a53uTlS/kkYja2p9mPqjhR99uP20TS0kL8SrA+/xD5
	VKX0o0f9X7ZPCOSkVuhZjQi3UHhhfN+pss043wzn2S57wDC4lOFrBqmyCVD7GiYV5lXntEceGns
	Ysljk/BGnIYjxFMRHuIWrjpFOk8A/pkYG3DZZeQRu6ZRhWmcW5qb/kjUO7ntqZ2cXKs6Zk4T97D
	aW0k7kQgyN7BFMHfOw2wazsj7DsVUqGPyS4jXaE57LF5i96cXaMySsiib2lbjVRNrLuKW5EMopk
	czUfewMWmAkVLQcBCadIjen6zk9FEP/GN0/0LSmhn8CzyEXDRsd/O4BFLC75GhEWBScpjWbe+3X
	VunlFf2qSblNRiBNN5MIw0IPHRlDkVC4MOBn9KjAF0glZriJ0EAJFM3Fq3DBMy7+Xk5QIzbw9Mg
	4G/kDD4SjNj10KFfUPSIFJDXb75QZTMFjNsvHDXyUfW4JBJ6xnz9MQycliutT0lKwe2yUg5VtrT
	SCo3RZnNaZwhbUvP+bz+LvvyeA7eS3AhHMkpMXDCQ3rGKqsQ=
X-Received: by 2002:a05:6870:612a:b0:4bd:f503:b009 with SMTP id 586e51a60fabf-508c4ac8102mr311878fac.46.1797356389181;
        Tue, 15 Dec 2026 09:39:49 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506bb3186d6sm2161791fac.9.2026.12.15.09.39.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:39:48 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Date: Tue, 15 Dec 2026 10:39:45 -0700
Subject: [PATCH v2 2/2] HID: hidraw: don't wait for read_mutex for
 IOCB_NOWAIT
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
Message-Id: <20261215-nowait-hid-fixes-v2-2-254e5ef62388@kernel.dk>
References: <20261215-nowait-hid-fixes-v2-0-254e5ef62388@kernel.dk>
In-Reply-To: <20261215-nowait-hid-fixes-v2-0-254e5ef62388@kernel.dk>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
 David Rheinsberg <david@readahead.eu>
Cc: linux-input@vger.kernel.org, Jens Axboe <axboe@kernel.dk>
X-Mailer: b4 0.15.2

read_mutex is held over the copy of a report to userspace, which can
fault. Fail an IOCB_NOWAIT read with -EAGAIN if it's held, and wake the
waitqueue when it's dropped with reports left, as poll doesn't know
about the mutex. Wake it too if the device is gone, as the single
disconnect wakeup may have gone to a reader that then failed the
trylock.

Check wq_has_sleeper() first. Its smp_mb() orders the unlock against
the loads of ->head and ->exist, which the release in mutex_unlock()
doesn't do, and the waitqueue lock is only taken if someone waits. Wake
with an EPOLLIN key, like a new report would.

Fixes: cdda2ee22fa5 ("HID: hidraw: convert read to read_iter")
Cc: Jiri Kosina <jikos@kernel.org>
Cc: Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 drivers/hid/hidraw.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/drivers/hid/hidraw.c b/drivers/hid/hidraw.c
index 8615a6a387df..20041ffb9d0e 100644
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
@@ -111,6 +115,16 @@ static ssize_t hidraw_read_report(struct kiocb *iocb, struct iov_iter *to)
 	}
 out:
 	mutex_unlock(&list->read_mutex);
+	/*
+	 * Wake readers that failed the trylock, poll can't see the mutex. A
+	 * disconnect wakeup may have been taken by such a reader, so wake on
+	 * !exist too. The smp_mb() in wq_has_sleeper() orders the unlock
+	 * against the loads of ->head and ->exist.
+	 */
+	if (wq_has_sleeper(&list->hidraw->wait) &&
+	    (READ_ONCE(list->head) != list->tail || !list->hidraw->exist))
+		wake_up_interruptible_poll(&list->hidraw->wait,
+					   EPOLLIN | EPOLLRDNORM);
 	return ret;
 }
 

-- 
2.55.0

