Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797356389;
	b=ZpQrU96RiJ1H/qvbN8kBMsisc0KBUS5oxqrGJwulDV2xOgLEwBA1uLCb9x2ib8sdkjGL
	 605zdD2drSIlHmEX5tj7rsxSgsRcsqwYTzwYGuZgbycS3dz/x1eDbOSd6CmgiLrnxVl1x
	 WTvqTN0MBFNAC4ajeydpoSJk30uclSll1LYnPY/mNFOo2oepk51hi696nNdFWzP7N7PXa
	 C5sJV1qylao85bJVnifs4jU0HUcOXe6Hx4OJeWB+qBn2R3L4CI6iQDxECckfkaBHwFxx0
	 cyCBGJ+uCM9uRnAzfOxB6vUsG4XiqT2JCafFcKlfC+aO7Rm0VUwtZndMFa0bGj4a9aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797356389;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=C3eNzFfP4T6AztJMpB7owyxZEjJMld/D/cGZlXm+pm4=;
	b=qVlrUkR/+r9cVBtihNtF35JeTA431qb4Ov0fxE6iUFlMpuncSwCWOtCJ/XzmBOlaGysQ
	 1eVF6Ix9cyF8QoHK0EKVx+ZujnwFtrD4n3fH3b63V1mRTLiCmXz1OrzMreBOzufSJAee5
	 OUSyMDYYUzkhBcbk35+AgW3YsJdjjL5Gksrtfd74j3uKez18IglHLdOwbDiF8jqfufOP8
	 wuDCdKqQ+NfPl+jE/o1mYCDIMk2DI2bHcvq5JrHKVbyblJ4Zg4Q5TdN+GuS7iq13pop6w
	 JI6NSba2GYKAG+tI01hmrPQqnqby93f+ZFgmXDHREJ+NsvG+llY3X0zAbaagroQIeKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=BZAxsPh3;
	arc=none smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1010B606A31D
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 17:39:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1010B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=BZAxsPh3
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-71c3e90bf4cso752862eaf.1
        for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 09:39:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797356388; x=1797961188; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C3eNzFfP4T6AztJMpB7owyxZEjJMld/D/cGZlXm+pm4=;
        b=BZAxsPh3e9ESbIp22hAHztZKVEF6hm+r2IBjJFnKNedXpFfVTTc4Wn2pgTBiFT+1B6
         4X8nLDw7pXiXSCrKwY2Sh9Vcqq9srZvx1GUomHH5QHYtFB3obB0MoWyi80TUQkGDipHK
         sK6Vr0m3HFlNMJivj3xYH5xIcl8GwJRcGfc6etDaSuXklzj49HP+MloM0TzQ1X1IxCzN
         2CJ0X1Nfaf6yuR55VN0ZfAmw/Q1f8J+WG8NiGZMyFswP1qz4Gh91bfloUHgLtGLk0Vv8
         sfdepSlEAnNq7itDDeXHRA8MJMq1VYOAlJfgX7okv7FyVSfqwGvG167AfBVuu+2QgydV
         ggSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797356388; x=1797961188;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C3eNzFfP4T6AztJMpB7owyxZEjJMld/D/cGZlXm+pm4=;
        b=QXC0VjTKX/8MGStXGmkxw/ll0Z55Rczzq7j3ehRpcqK+lJDRyUTtr17as1ZGRvdnUI
         aqDQRdg5+4IhpZGRYbdky3tYklBuMpnsK2/NMpPSYUiJV/O52/IDQLYKlX+BjZQVBW45
         Taa828+Qhq7YJ8eQhCYsCiqQjluY17leoY6HLWLBSgGRTA6YvrdOUhqVcqE7tH/9fecJ
         WZp9hUDnUM/Wineh7/KkRu/L4xwVXgNQyKANCGr9A7Aw5NuSvVKrYLpXzmZVCzSH4g9E
         SdfKwnTOxdmuSqjddZcHikcQ8PH+QYE7nBf+gly9I3luWQJNc+zGgbIC4Ky6hDTYBJRi
         E4oQ==
X-Gm-Message-State: AB4q+uEaNJZfahiu0wqGAL9ZstoJwJHeFnhT3irnEyeOc5Fa6cyAghJE
	3SDqTiorves9e97aD6+vu/6BOYDiPC6tYutt0aycv6RLeVjhJfO0hhGLDOAVcjc7hg0=
X-Gm-Gg: AZFdTZcRZr/FUAo8CpUOmnhe9ZAxdGqdYl3czi5wXZ2eU3C9LgOctt59AYB0+TY6fQA
	M8uLqy7TVthTIhxPcMhG23h4WPBX42sAgDtHF3uPvE2VDswjYTsgNtigmhyEVkmGsIEueSCLr6d
	o4HePpSX8uNsc6Zg6FPbiBQt/0u0KtZMPivpdNgP1zOv5RYuAbM04ovm44yyifpxnEXmSO+XvZs
	SHtFIJgdrQcA50V/lH6Ft2EPG3mMIeuT78GEsmGcNbIlwYgguJF32x6Usv7q25c8aqAdL0qFhdC
	Df2IWc9WLutDbLDT455HnkDLdV3PZvzyDt8+uvxcT6RxdOLP2RVQ6qQs4+xhzj9jIOZ6g1UJVrx
	6jyT6ZaNQS4ZuSRL/63zefpolyUfR0zB43X9Gv8RKfU7LTQ08Jezu7wGpAwZQeAVKEyk8NuZKIp
	OP+buq46Ym4CvamhVojR4u1loFyDTHU/0bVwsxpILl8zQl+CeWQVp0o7253sdD5ANVwJSbmf8Ly
	bd5OQvmKqfOzkXqINLRcD2HPy4/KtHpRz69Jb3lkvA9QSxHzI1TWlGMxnNBOk1s8k20bfdkJwdy
	X7IFJW/NB7DRZrJaQtjbI/xxhLd69lFbu85FFhcL120TR2jAO/1uwfq302DN7OmAr3NgT3gxLci
	3zdRib4/Ac83fX32aKVIumH8FKyr0YC0PUJUEoB4h8aa4bAA=
X-Received: by 2002:a05:6820:1f13:b0:71b:e27c:8b6f with SMTP id 006d021491bc7-71c62393607mr7965772eaf.21.1797356387954;
        Tue, 15 Dec 2026 09:39:47 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506bb3186d6sm2161791fac.9.2026.12.15.09.39.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:39:46 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Date: Tue, 15 Dec 2026 10:39:44 -0700
Subject: [PATCH v2 1/2] HID: uhid: wake readers when devlock is dropped
 with events left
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
Message-Id: <20261215-nowait-hid-fixes-v2-1-254e5ef62388@kernel.dk>
References: <20261215-nowait-hid-fixes-v2-0-254e5ef62388@kernel.dk>
In-Reply-To: <20261215-nowait-hid-fixes-v2-0-254e5ef62388@kernel.dk>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
 David Rheinsberg <david@readahead.eu>
Cc: linux-input@vger.kernel.org, Jens Axboe <axboe@kernel.dk>
X-Mailer: b4 0.15.2

An IOCB_NOWAIT read fails with -EAGAIN if devlock is held, and poll
doesn't know about the lock. A reader waiting for an edge, like edge
triggered epoll or an io_uring multishot read, then stalls until a new
event is queued. Wake the waitqueue when devlock is dropped with events
left, also when the queue turned out empty after taking the lock.

Check wq_has_sleeper() first. Its smp_mb() orders the unlock against
the load of ->head, which the release in mutex_unlock() doesn't do, and
the waitqueue lock is only taken if someone waits. Wake with an EPOLLIN
key, like a new event would.

Fixes: 24a47d21b1da ("HID: uhid: convert read and write to iter based ops")
Cc: Jiri Kosina <jikos@kernel.org>
Cc: Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 drivers/hid/uhid.c | 21 ++++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/drivers/hid/uhid.c b/drivers/hid/uhid.c
index 0fba94aa75a5..dca54fcb05aa 100644
--- a/drivers/hid/uhid.c
+++ b/drivers/hid/uhid.c
@@ -681,6 +681,21 @@ static int uhid_lock(struct uhid_device *uhid, struct kiocb *iocb)
 	return mutex_lock_interruptible(&uhid->devlock);
 }
 
+/*
+ * Wake readers that failed the trylock, poll can't see devlock. The
+ * smp_mb() in wq_has_sleeper() orders the unlock against the load of
+ * ->head, so an event a reader saw before it failed the trylock is seen
+ * here too.
+ */
+static void uhid_unlock(struct uhid_device *uhid)
+{
+	mutex_unlock(&uhid->devlock);
+	if (wq_has_sleeper(&uhid->waitq) &&
+	    READ_ONCE(uhid->head) != uhid->tail)
+		wake_up_interruptible_poll(&uhid->waitq,
+					   EPOLLIN | EPOLLRDNORM);
+}
+
 /*
  * One event is handled per read() or write(), and readv() and writev() are
  * documented to handle one event per segment. That's what the VFS does for
@@ -745,7 +760,7 @@ static ssize_t uhid_read_event(struct kiocb *iocb, struct iov_iter *to)
 		return ret;
 
 	if (uhid->head == uhid->tail) {
-		mutex_unlock(&uhid->devlock);
+		uhid_unlock(uhid);
 		goto try_again;
 	} else {
 		len = min(count, sizeof(**uhid->outq));
@@ -761,7 +776,7 @@ static ssize_t uhid_read_event(struct kiocb *iocb, struct iov_iter *to)
 		}
 	}
 
-	mutex_unlock(&uhid->devlock);
+	uhid_unlock(uhid);
 	return ret ? ret : len;
 }
 
@@ -835,7 +850,7 @@ static ssize_t uhid_write_event(struct kiocb *iocb, struct iov_iter *from)
 	}
 
 unlock:
-	mutex_unlock(&uhid->devlock);
+	uhid_unlock(uhid);
 
 	/* return "count" not "len" to not confuse the caller */
 	return ret ? ret : count;

-- 
2.55.0

