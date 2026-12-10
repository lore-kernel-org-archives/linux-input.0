Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861858;
	b=gpuSTKlKgkAlxupQ4+jzCCDQe3lf5kQJaZSLLCYBSJGjI6m19IG5nRdGsPGrrj+O006Q
	 cfje+BAaODd/BmWFXB9sD4A935BJgXYDDLBvmF8GuDVXcho5pIWawdFg+u5Ta8vJ80/I0
	 u5EutZSytp+foNB1rn7/qC3kw+Bc2/oaBdaPRbZ08oC9+FCzIxIr7zhG+k3uUtnYZGLCA
	 UrVnyVI3cZDmXp3whsEI6Ue6TH+e53wvnI/kG4qQapgPLYl23ia1qe7yuIFY+7qWrYQFG
	 0cvd2esrpBXcS+Td2pm9VYuLyvEJQHlluRRA3y5coLbpawOqYh318+GluL1pRBsj58w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861858;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pUvV00U1d8KeMputt9rn9zRK6cETmiYoD+pCNkQoEqU=;
	b=v+dT6LoFv30ZMNkQRLm4sD5XAw8XW9T37wzMvRD09fVa7uGEK0xCQ+wpEbYvhs5NNcPo
	 /jc8Obt40hKweMaIyYFVRbJF5KhKj1IYbK5X9fBGqGovsFpCTiQZL7yRNJcJpRZ8gqEQK
	 /tcp9cQsf8W0hyZohBHurZT8ZpecmqCDSp55MU7x7wtRPvf42xcv1mqEd/b54sdQkanSw
	 4NOckPGHWRUJOIvro20nCH/LppmuGwpVzQ1dJCVCSj7qXyQc9Ec/ahc4U3X8D9Eijh1h9
	 uYgkloWTolk03CQ9XW7WwtIa7Z9xRUwLj5bkCMXwvWu8LYUXbVSx+lprxwotMnZshbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G4eIBgsm;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A618C606A330
	for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 00:17:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A618C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G4eIBgsm
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-389abda70cbso2057381eec.0
        for <linux-input@vger.kernel.org>; Wed, 09 Dec 2026 16:17:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796861857; x=1797466657; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pUvV00U1d8KeMputt9rn9zRK6cETmiYoD+pCNkQoEqU=;
        b=G4eIBgsmXXWV1ecEyz4kfUPomctDA5zUl0h+lFOLnu77HPCQFzRVro094BX6ngxBWm
         iRfwPrTY1o81s1m3iwVn9qyshoNlfTK35vI2+1SXzwAfhIq8FNyo8N5XpuuhzsjU/JxP
         C+Dq20tbkzVay51tJvjAhsPZbxcHVAV+PiRAqiHjBEVnVSoFSSdGgMJN+94yNvjxYzik
         6hXFXDZzyv8l56kR9ekBGIIksLhI0DH+L1+pJclTQTU1cCcgFSDBRdYFkb0IyFMBLG0D
         FZOGp95Tv/q3Q9r/cRKSwQbKcaDlrffPMUVW+YrbTtDyrx3Z0OTT/Oo7kpWHQAdZ3w/u
         yeEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796861857; x=1797466657;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pUvV00U1d8KeMputt9rn9zRK6cETmiYoD+pCNkQoEqU=;
        b=AyGiqv8McuBVW3o6oWmngV/IlYGGpvQ6qNc8A/yYbqsC/b75JtaEqpl6y39+xcosh5
         FIgNsgCvphavpC89A0vPlIS4FYWFMiU07OhgB9/VHkmu2w3+eCnNrvhcsdbKJFLrvYuX
         pIz7EqfwFljSCNlgKP+p3VeV0/ZZE3XCRUKCuo9kjrSw/lY2xJwZ096GONRgyuKtkSfh
         AeKJgYcEOuagxe1CrrqbWzngyjsxd1KGC8N8mQ34bv0to3eu+bDCarx2hdO/MvAB5+Jk
         zLsLclZlh2iRFzHgmPES5/TBll15z/NHJwRlqzZzpK4NEoIIBI2w4ArZaHRPvXEepsLM
         yaOQ==
X-Gm-Message-State: AB4q+uG8e1bkCqaqYilH1M31HPoxXS59AwWrP4DrW77HGzxgJL1uMMj0
	eTh5whwkXeTqnk1uLoydPUH0SOfXm6yu7zdDvLUEa44uP7E3wNsxwZYp
X-Gm-Gg: AZFdTZerDAT1FmwoEbcXS0xRT5m9U8m9ymtdo+xUtn/fO9SKntlJz94BGFaVOpI3PGW
	LHczzBickWYNbtXACEyiLeFHbZIcp7FqNeOvrn/KMO/0mzIiKt/cR11Ugll7yTng/ihVaYoImNh
	KnRs5gO2WFrHPvPowwSRDD2esSDm9nigzlmC7jnVs8jB3Pnf/J65/fU+opbSepC0ZBCxzGED1gP
	tux8WNESHLZ98y4anjt0B6qb0kRnm6LGsWADIfw3mc+yZ8SuS30Id5emXsxGt5XiqDG0c2qbGrQ
	22cJVz1aa8xR9hTaZj+k3A9Mrw9ec7vLwiXMW/nM+TN0GP9JL+qNLEsdXsL7MJxAk9mnCwPxfn5
	/IlSy1dKUjuoZc6qKONiOOuKeUWhP/lxnAiaxCtCrNZlIBY71RAVP8lDQDl6SODcfuSN9o0iJ66
	gO9wjt4n5ClZqQOYvqX9zklH9J/lK+vITmU346+a/9RgsihfNjyJe5MyGDjymHMsHYyzRcXnc13
	wYXj/BeYvGK3yP2u3Q94YeIvabCB5H+9VM7cP7Y5BtqCjATn1oGY/AgMc5npwedLyRksi9Gtojt
	RJLX4VR0R3fFMajVPZBaUnApY8ywwCceqVcsgfKWJlqEpERVUvbtmgixD+z4u8H2oU2Nw+ph9Ol
	hJ4LG4H1oEH32jX5ukyCYtxHOLBErYg==
X-Received: by 2002:a05:693c:839b:20b0:387:312c:1d5f with SMTP id 5a478bee46e88-389bc5fbfbemr4465615eec.21.1796861856652;
        Wed, 09 Dec 2026 16:17:36 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befeb416sm15328572eec.29.2026.12.09.16.17.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:17:36 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	gregkh@linuxfoundation.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com
Subject: [PATCH v2 8/9] USB: core: quirks: Add RESET_RESUME quirk for MSI Claw
Date: Wed,  9 Dec 2026 16:17:27 -0800
Message-ID: <61d1b83407526d42fdb19d6bd3ab7183422cd7e3.1796595081.git.derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796595081.git.derekjohn.clark@gmail.com>
References: <cover.1796595081.git.derekjohn.clark@gmail.com>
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

