Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796343536;
	b=PL9wRFeSK5NAo/8eiXRkRupp6jVZE5EQThxNJHOEYTjnkzmQT3DQDHuSGWjmR+zuyC+v
	 f1BW2jrsMHNCVfKJwI4fQgcyqwgBPzj446n4daOfYjecfR5GZpZHMtIjbd0K1obFLP6tP
	 ogL0qLaDeS3GM9jerafXOAEoP3U5MSPL6THILxAdrH64ptm90Y/R+qPmrp8J9KRq1Iq/4
	 /RasBv2Qm7HaWvi5UMBy4H3guQKEXZo0ig0/UXtIVs2UiZsoXv8TFu9SLy5PZOGMIMKFM
	 csFQxrrjQpPQoVv0vDbDHM6VoMupAdrWwVwm+FupGNXdN6EQ6qgidn+CI/bwZFuTrEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796343536;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ub+V+suOv6227N+PaSO+MAdAnIzU/IIURpxPASpue4E=;
	b=FZ7lybKDmGsi1DQBfGNMF0vA6p/3dqTm4eP7Q5srO3kIM4IuxUigg5rSlS3xIpn3vLsu
	 9u4mQ6F7WT8q36fNPzIGXGcKK+MAGabc+xjkINwnDUMzas/37vKwx+gVj4e197dKFkQpM
	 2RxlZMMs0a4IhiGfbK1/p7Y/zLPgybSao6IMQhR2DnB5JJeTxs4w5nq/mx9sB9BLBGl+8
	 dzoILeqkbY8n7re9KGvIfjTgX+j0F4Z9tMyFjVlO3JleKgnzxhO2X/VdpXlg+xSUd3aXB
	 YVPaYsrnhT2MfWVYR3ciJ1aYwGMzHidNpRtn2RsZtkYKS0H6C0Ce5n9nlkBE6qGAv2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qvRBtS1t;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7AE2606A69A
	for <linux-input@vger.kernel.org>; Fri,  4 Dec 2026 00:18:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7AE2606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qvRBtS1t
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-386bd881d39so611294eec.1
        for <linux-input@vger.kernel.org>; Thu, 03 Dec 2026 16:18:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796343535; x=1796948335; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ub+V+suOv6227N+PaSO+MAdAnIzU/IIURpxPASpue4E=;
        b=qvRBtS1t7bgAgkAvCawnyFLp8jxpHToikgGS34sqTz+t8epPn2abAwebDjqmo++na+
         dDlh7pCbdCsVE1WYsu6JYWD7qbi6PIDb3BP1zUI4tUtFdGKzh4a7m/n99R1/E4CAPNH1
         XvXrv+PnSe+/dUqFUvbA3EmAr5H/9Ey/UxJDfr68F2RWucT90xE7lFzk37vT3eFkOuUE
         otPzkf5rTfjHAEB01sAcDWl77XpYH2nHV7wiAqe3nGoHosuwlE1LxaWpgUMCj7/wnrlf
         2lrAUB1V58MHseW86niaipJ/TPdO90HOnTvDAkzON2QHLZJv+5HtQQJkfckYxF2Xh5A3
         nZ6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796343535; x=1796948335;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ub+V+suOv6227N+PaSO+MAdAnIzU/IIURpxPASpue4E=;
        b=uubN8nWZiq3Fdc33lMTTWeM3GTd+Wo1QlCQ6fOvoPGrlJrVYShz0jBLnVawzuflI3B
         dmJr1BLmjWxdtpVFCErEpUptbGu9eiIerCATQ0iBz+ajW+nxxed8jPJ8LFFlY12pBheY
         3lGyCACUUf2rNQ1zk4MztDtHVG9mLGZceuCg+SFJ8VWZNrVHkT5zb2r1Fsu5nlFPRg1Z
         j7ZmPwjbXADCbz2WMToxJirluwn4RDGNIAyCZeq2j1cdXc52AxiO5aOLf8DKkKbEgi59
         IMc6O8nVqIoIIii/Tyzabrx7nuMeYg1deAu1tPpQHZLReOJ9Y5fDo/Wr23752rOque+V
         jQDQ==
X-Gm-Message-State: APuU4Z+gvFNKIOoQEpmpCRWhckDtWenVhNr1yyuA7WgW4QsqPMXqnp2G
	oRxAO1yKMCI29eFxoM30VE1WU+tQWUhOi4yMafkTiGczldi9XYk0cpUVxg6pYw==
X-Gm-Gg: AZFdTZdJcugs7KW/6cYjgzWIMCyZVz6S11lz82xMw9tIaq8LUx3b4ohM7aG68gYnMQO
	EPowXkeeYB1A4IUEVbCdHz/qYopiVnP/0hC1qf4ZM1L8RsK68rkXjhEWMb0orwGtrmzJ9bW8iQx
	phmPKe4qRAp7RwUs8RdGWso48oNrqWesdtrsIut6zJZSbIJ2mi9KRmdUovlV8Orn18gtTwZKJyb
	OrRABPvmfGw9iGGO5X61rGBDw8lrik+fSn+MxZlymEieJmxBTiEjju1HFPVXVJ6UlzkmqIV8k+G
	5rgIx//0NtVVaA+jE6L43zYEtkuiWTNMWqaSv2kdgBfkNvGblp5aKDuUbqluyTPRgVnt4uDJ/Eo
	1+3rq+qcO3fNQza1j437xvzH0xccUBS1D1FsTzb7UozrioEFfdxDmDp7nVnb39zor7buMzwm0DS
	wg1zot/gnaFvucshwYLXza4lk/qVkxNIj7OTv4OAYLveklN7z4Bq49mfntflmNSBnQpd1uJ7Ykm
	UUdRX9VngKeLtvfrK2xf4SF59ZPKxhzwY7Xuhj0IJImiIE6lBR/odymg2fw4AWW4yTpOHtVCzb6
	VtKcuzg/qu2Bas9czEnJR1ZO7yUbQiwKU/e1lQY34xOvR5RTHIafvYs81ZyX5HcmeClzkz78m+X
	XWXM+OdZ64kWfrwgstBDekwxUfoUHvEksdVvTFSwqV6VY1+kpa/k=
X-Received: by 2002:a05:7301:2a29:b0:386:b025:1e1e with SMTP id 5a478bee46e88-387521038fbmr467973eec.16.1796343534756;
        Thu, 03 Dec 2026 16:18:54 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm1130836eec.12.2026.12.03.16.18.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 16:18:54 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	gregkh@linuxfoundation.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com
Subject: [PATCH 8/8] USB: core: quirks: Add RESET_RESUME quirk for MSI Claw
Date: Thu,  3 Dec 2026 16:18:46 -0800
Message-ID: <20261204001846.3801336-9-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261204001846.3801336-1-derekjohn.clark@gmail.com>
References: <20261204001846.3801336-1-derekjohn.clark@gmail.com>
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
2.56.0

