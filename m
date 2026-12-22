Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797980660;
	b=HSYdd14oqly5U1StAt9eC5OZRuwnMNj54pchahlP0kTuPxPatOx/SaGIS3o3t1D30bcv
	 WssbLxMwXe6j8irfefc44EyNrIp5sHyFsPU8Wly/j3LQ/+uGnKrXen0ytSixAE7AppDBr
	 4v5nr/1ozfklopm3g7lAyAdUbP/UNfNKQc5jbLSA3GRoY8Aq4kf0Q7Rl2CmbEzryLo/n9
	 wM6hvIaWArcn14EhGjLdXuBmZv1HNw/pzvMQoU5RPigh49tYJ4H/4P+/X+mKK0ydeTUks
	 gZI4JrJOCTXdNFkW5HpySvR9DABqnXljbrzqa0Mji08m2ZrSWjnvY7twXg4ZPEnDyTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797980660;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=otaczmvd3TMvho9BHMtxW56zoLGnT/H0eToyQjFByyA=;
	b=VLGy97QRQMZ3UPPKFdiPAQFzbPUyzcMV+g1UeS+fKSwHaI5zInoT34hR+f0+dals6PNy
	 ovQfqcWjZ14+FKNoFy/+DjuabMLFPIdirRwe8Qg/VvCu6KIP2IfUE5aGV96c+wXylSUv0
	 axqKmK/52j5a/TFOhFZ7ZZujJMw34jGGvqL5Gj9MyFzJ7ngmvUHnamFPJAwm+Kq3S16Cg
	 4brZ9a2alCi3KHYCXuR2lBbdJtKTy3nk5XhKrgjpi3rarVTvpdAuuKHZ00PKI2sst3LEH
	 efCmdC+1Cj+CS1mj+8I9w6sEqQC6G5qRKNOlz6I+IQmTqY4Ex12Qx9Ka1MAuFYUdmfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=djcnGY4x;
	arc=none smtp.remote-ip=209.85.160.71
Received: from mail-oa1-f71.google.com (mail-oa1-f71.google.com [209.85.160.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FB44606A334
	for <linux-input@vger.kernel.org>; Tue, 22 Dec 2026 23:04:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FB44606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=djcnGY4x
Received: by mail-oa1-f71.google.com with SMTP id 586e51a60fabf-45e6091d8a1so803816fac.1
        for <linux-input@vger.kernel.org>; Tue, 22 Dec 2026 15:04:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797980659; x=1798585459; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=otaczmvd3TMvho9BHMtxW56zoLGnT/H0eToyQjFByyA=;
        b=djcnGY4xJVRUxKsN4uVheOEfyiwmZ0hG3RsLFRNV/sfM3nLVHiDPNRi72FAtOMcH5y
         zQC1adEugvP/7+Tin4FWZXADNlL6zF+Di6Wfqj+odVo8eQyJ1Ilbytec/iUPWJMRzHhT
         AJntS2D11S93c+Tf2e6INRy3mZgLnFT1Ki/AJljcu3Xxini7/lxiS+xfNC5fM5oVAOCs
         ltWTCNj7WTkvR1wjUErDcby+V0MMKL/lFByBy5jGx+6ksfIf8P+LxO58sxp2b0e4xIVR
         qiRRdANMDpJ0rAXoA2aB5Dk1auGg6/Wl6lvXld33XH4w9sJvx0SLH5F+i6MOCG2d6rUy
         wU8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797980659; x=1798585459;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=otaczmvd3TMvho9BHMtxW56zoLGnT/H0eToyQjFByyA=;
        b=s1XM0ETsKoAFD+JgEDdScNFw84ZDzUd5GvT3+XsSPrmhX37XqGEJcsQcutlHh/8AI/
         +4HrM9KmVlxr+xNhYUeWH9T9De6vQQodIFN9gQpG18gB7sBTKTNorpTkCna9Ow0QTD74
         oOp+z9fjWC/hc5jrm9l9aE3MnXeBHNRN/t4VW/bxYnm09AtzWUPw4ejc9ku39dRxHING
         8Tf+N1vonk7bW+gDPf+AxP6b2MXaniGbm/q/vMpJ6s6qWRsSZdJ2YNvFPmxhA/3bjCEV
         aqrswvzUUYgc//8LSM9qJavGck9vXw/0W3QO+OZqqe+gFmkxN9+CSkk98REPXiYcmn7+
         fTwA==
X-Gm-Message-State: AB4q+uGojG3hHFT0AoiQXk581UdVRezZQ9q+tQuRzq/bvmYwN5to2f0t
	HISMOYmDobB2bE3NgNqbKJB9R5bsgItiuDVg+nczxxG+WovRA//AXRkLSyLbi/HMfXOJC/tWTfO
	W62rRrcptz20FktQWB9AmeW5FKPqiJmIp7AXEh0Z5r211siYBInuYjNmDdDsqsEIbPh4bGkxitb
	dnh+TIgX+/MyoLl+v0v+AeDwcPNzY9YCvwRqRpfOSXSRb96fhmSLY0KdhzJihPIQuIYoG7D51SB
	7A=
X-Received: from iobmm27-n1.prod.google.com ([2002:a05:6602:711b:10b0:9c7:6818:3175])
 (user=zhenwenliang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:150c:b0:579:f56e:45a2 with SMTP id 5614622812f47-5899eac8426mr3081700b6e.53.1797980658902;
 Tue, 22 Dec 2026 15:04:18 -0800 (PST)
Date: Tue, 22 Dec 2026 23:04:17 +0000
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222230417.3574530-1-zhenwenliang@google.com>
Subject: [PATCH] Input: uinput - wake up readers when the device is destroyed
From: Zhenwen Liang <zhenwenliang@google.com>
To: linux-input@vger.kernel.org
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Content-Type: text/plain; charset="UTF-8"

uinput_read() sleeps until an event is queued or the device leaves the
UIST_CREATED state, but uinput_destroy_device() changes the state
without waking udev->waitq. A read() blocked in uinput_read() while
another thread issues UI_DEV_DESTROY therefore stays asleep until a
signal arrives, instead of returning -ENODEV.

Wake up the readers after changing the state.

Reproduced on next-20261210: a thread blocked in read() on /dev/uinput
was still blocked 10 s after UI_DEV_DESTROY from another thread in 3 of
3 runs; with this patch, read() returns -ENODEV at once (3 of 3).

This problem was found with AI-assisted search for siblings of recent fixes; I have reviewed the analysis and the patch.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
---
 drivers/input/misc/uinput.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/input/misc/uinput.c b/drivers/input/misc/uinput.c
index d32fa4b508fc..a626fc95ab54 100644
--- a/drivers/input/misc/uinput.c
+++ b/drivers/input/misc/uinput.c
@@ -309,6 +309,9 @@ static void uinput_destroy_device(struct uinput_device *udev)
 	udev->state = UIST_NEW_DEVICE;
 	spin_unlock(&udev->state_lock);
 
+	/* Wake up readers blocked in uinput_read() waiting for the device. */
+	wake_up_interruptible(&udev->waitq);
+
 	if (dev) {
 		name = dev->name;
 		phys = dev->phys;
-- 
2.98.0.rc2.307.g244b56dba8-goog

