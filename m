Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958532;
	b=xFyWJ+PJFB7mOYzpkWizKWNjdoA5beNS9NSjpBu5BS8AOleDWc7spi3J+kAcNDAGzdH5
	 SwH466PXlQ210BUpVrQpHGCjSklwsr7vzD8J77lTEej66rhpQWAvanftGqoHtEuR0wdjl
	 urL/VlXexFOdotIsySoX7mnBGTziZS0y7THrHhAKawNf+IRULPtMCeeS92ekjYKxDdPb4
	 ULMEPYEhWEQTYrwJYoHDCDDzYxJbWHQLG2yjdUa+QMbfsd07ho0BA2CdZwOvZVEuD7EmK
	 m5CyG7FMDKRXGMDV9jXaJYLSCWHjbNdnWqGEoztTC5oYjXfkdS2I0Ub02AqW1UnEscg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958532;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pUvV00U1d8KeMputt9rn9zRK6cETmiYoD+pCNkQoEqU=;
	b=dfxzGepLUcfO8yTQhnyeMs/wHUIeGMOCWFsWDdoFZ30MhYzhmQZCSvdjl5SFlQimktuK
	 5Zr6w5JGkYn44jNLav93sMpk6k43gv7fT7StIZXcY8TSwRk9KHumgrB9z3hAcyODKSa2D
	 ReS8Dv4qA5Ckf44a0POzt8+9No+JKyEkwMUQ5uN9UpQQL5PSPhlLvO482klN7MIWAVOdw
	 7DML5gz4SDjlqXGRooC4oU+ATOyoco2Q0Ye5SxIlaWbsCWS3xm6mStzTAc/fgsf6mYFGM
	 b3LEWlWT5/+xgeCzt3WidcvWrIE64HG6ES24OIj0Mt1uHy1BaMXq0wyuHWIyRSdkhHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YEPjLIRL;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1E24606A336
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 03:08:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1E24606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YEPjLIRL
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso946756eec.0
        for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 19:08:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796958531; x=1797563331; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pUvV00U1d8KeMputt9rn9zRK6cETmiYoD+pCNkQoEqU=;
        b=YEPjLIRLyrsz9y/cWipWRu9mMMPJbKmP2EEKv+F6xuzAjCM07HrmSLAj90bj/38tjm
         BPCu5GqSoPtNgR4kvrXMG5qB3KdS408vJxmfguR2OYuGOZd+d8pbyRIU0hjmoh0j1dFZ
         cducz9iLkJGohVUkytR4oFM1UpbdPv9Rbnn6wDTnTX5yhuJwEBB0xQSCl2Ubf+KQTxLm
         gapYEKQrPUEuEUqtUI7rzRroqK0M2WSobhHMQK15lHxQJ0OEMtNMoY5alZh2hoDXOKDA
         Z353r8h3NMCsmY1Bp6NFDlAbvnmBwR7hVBRcLvh+AztSl6EuTn9NwMUKiSEmV0JVqMAr
         QaWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796958531; x=1797563331;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pUvV00U1d8KeMputt9rn9zRK6cETmiYoD+pCNkQoEqU=;
        b=ZpleAPJBL7GfnAWKv38tRQHTxm59hXFYjjR5NjN+2hpcQ5D21VVtWIJQ+/TYXVbAd4
         Ut1OnZtsnCQNgRMQzvqT0Mj7tQmzEfUYtyAi1ETf+CnJnozaQFY+hIqD+xLK1lMwG4kG
         42MTbqBFRT4m+AwT76ZjRPlcZjhUb2Y9VxLuMLSaOcwCnup90uMphvqz7TrjnR8OtO9G
         CDBldSKedEVNhX52WqQ0Vtez/wURhUKAmRS/WXhRXOytQ1myntHF7d1Ovy4dO63kKKPU
         0XSU9pKkg6RadroFkXZ/+scc/Sqs/zIQ1apGjdmRHj10hVuXuRQmKRiulX4M63yn8sQC
         KzPQ==
X-Gm-Message-State: AB4q+uFW85Xa11jitZQpfJa1uKecGltUiD2dD/lf7zLsSQXMzhHgW1IB
	4ntooNah+jixCKSe6S7zVGcr8HLtWTBojOLp0j3f/hvQJMr+d3cvfa/l
X-Gm-Gg: AZFdTZftU+2bowqXNKhxBzEAQHKlUWOTuLesR9csPjEQgm1pKDixPpe7RLY+GfEL/Et
	yQC/tOlJBGvr1igFIIVwAd2FsIbko4xGlo4yTWs3SnmJgitZ6SL8G4i8/5ERK794c4EZED0gYbc
	TII7oPTU2Gpb5syxYMHXqiJVXGPptl/3Vgh/grEzoN80j/q+J4YjMiYGXKGaHqK6UsacP4WnsCV
	9Nm5JR4kDnsTQgaxnB2qDF4eQoJEGEx4qyn5dYlgjW21CyD2ki5NLbRo7FinNy04shc+uuS5Ggk
	U3sBeXXzNzSOTBPA7TfjhP57vAjVoIJWVUi7i8xAfKCJPpA6pKvEj7KvtisffYDAVzCkXn5dXaM
	5F28lVsQX8HTjb34T64/FzEpJW02fTsHO5+bz4Yy5UbUy8oEOHJJKxVzXVx3qEDtCla9dNU6Qyf
	ikR+0gcGFgcPbYDAqaBUEBW4lAjOA8HLM6H7g4KdM+uSfhvDZK9BhPVcv3cQEzodG8sG6jTNuPF
	VB0CW+z+UioSZfSmTD+JH5iEM5ynPnNjJMQYC0rtO+yB1l4hLs5heAa3t5Neg9QdbLsvSAsOQtd
	fwpWLTPRX0f5XibeF6W0keyaqWcYFHc84t0NoI76R20wR1KLVzr4CqOtDXjHKKtdrutebG3lUjR
	8iAo2ucuYm+64ve3ZsNXX5YAReslCPY26L1QywdCLEONHCPnbu0M=
X-Received: by 2002:a05:7300:3b08:b0:387:4cfc:7ea0 with SMTP id 5a478bee46e88-389e344f94dmr1307408eec.2.1796958530864;
        Thu, 10 Dec 2026 19:08:50 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e7797929sm920007eec.19.2026.12.10.19.08.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:08:50 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	gregkh@linuxfoundation.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com
Subject: [PATCH v3 8/9] USB: core: quirks: Add RESET_RESUME quirk for MSI Claw
Date: Thu, 10 Dec 2026 19:08:43 -0800
Message-ID: <20261211030844.1379480-9-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211030844.1379480-1-derekjohn.clark@gmail.com>
References: <20261211030844.1379480-1-derekjohn.clark@gmail.com>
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

The Claw does not come back after a system resume and rebinding the HID
driver does not recover it. Resetting the usb_device does, so add
USB_QUIRK_RESET_RESUME for the four product IDs.

The quirk is device-wide. In xinput mode xpad holds a vendor-specific
interface with no reset_resume, so the core unbinds and rebinds it on
each resume and runtime suspend is refused.

Tested on a Claw A8 with usbcore.quirks=0db0:1902:b before the entry
went into the table.

Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/usb/core/quirks.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/usb/core/quirks.c b/drivers/usb/core/quirks.c
index a4bcbe9c913c..c0852582fa49 100644
--- a/drivers/usb/core/quirks.c
+++ b/drivers/usb/core/quirks.c
@@ -469,6 +469,12 @@ static const struct usb_device_id usb_quirk_list[] = {
 	{ USB_DEVICE(0x0c45, 0x7056), .driver_info =
 			USB_QUIRK_IGNORE_REMOTE_WAKEUP },
 
+	/* MSI Claw does not restore its USB state on resume */
+	{ USB_DEVICE(0x0db0, 0x1901), .driver_info = USB_QUIRK_RESET_RESUME },
+	{ USB_DEVICE(0x0db0, 0x1902), .driver_info = USB_QUIRK_RESET_RESUME },
+	{ USB_DEVICE(0x0db0, 0x1903), .driver_info = USB_QUIRK_RESET_RESUME },
+	{ USB_DEVICE(0x0db0, 0x1904), .driver_info = USB_QUIRK_RESET_RESUME },
+
 	/* Elgato 4K X - BOS descriptor fetch hangs at SuperSpeed Plus */
 	{ USB_DEVICE(0x0fd9, 0x009b), .driver_info = USB_QUIRK_NO_BOS },
 
-- 
2.56.1

