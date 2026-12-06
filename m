Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796586215;
	b=rmoGBESmWcjG7u0Vw/VxiMW5hbiEfBNBotxxZ/wJBEs7nE6iwTQY+loPlXp+tAtYJXMR
	 nKo4lS61Zu7I8iuapPmPbvYVVVeY/RM5HRFAGgwdvA2pM9rxbe1mVirVs8/j/+iiLgVd5
	 Mr2wD+SgtBscoN7Hkv8EpLs1znV8BzbOd0iAlo08oRAcS71oVgd3U34Ye3KIxrsWjZpyZ
	 dUKtrZvunc5FWtApM6TqXejfde4+5CFA5px73aWJDcnfBI7TZm/ht+iWULdDA+Muzp1uc
	 RD2Gwa50OvWDubKfQ1XZa0+FhAZwB0l8UIwwHhKlB8wzyMaEindx8q9BFf1lvwQdYaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796586215;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WDouqzeSUG9mzV7Uf58VtPC0DmHjJoZtEwF0Ulo+c2k=;
	b=5LR122y1DRPEZdoTwComU0YyX0H1Hs9mz+Ln3MlJN2PhejGr+h9Vy/gU9DsvJtZugIwa
	 b15KFmrTszgfS4nIl405hN0xl4JlJCj6IO500Apgu8o/XU7iT6uoU8DXaygqwyQ/zn/EP
	 8QmfujtOpkAfNtIfAORtoGz2PlcapJbksqWM9AkvVvsgXjJffGVnL67WCWQ3feSOw2CbI
	 eJDty19SOuSURBbklo77s9yP9wY+pzvOzmY+zQujrTgbt3WD5GI180Ornl4xcfOz0hArz
	 O+LlnQ2KCRA5HoDkHxAcsHAL6sVjtwwNelUGMxDiabl9w3zXKxt+wj2/Ui5tT4AqONA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PHQ8M2CL;
	arc=none smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72BCB606A31F
	for <linux-input@vger.kernel.org>; Sun,  6 Dec 2026 19:43:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72BCB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PHQ8M2CL
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b4d6981c67so15486277b3.1
        for <linux-input@vger.kernel.org>; Sun, 06 Dec 2026 11:43:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796586214; x=1797191014; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WDouqzeSUG9mzV7Uf58VtPC0DmHjJoZtEwF0Ulo+c2k=;
        b=PHQ8M2CLsdpqOvFs1MbuOGQVLqLtKkAhIFKcSW6wzzgEByYUBnpJUTjnN0ocxsInRi
         a49rt/azHUPH3TXaU36B0jwapRzHlKR9fpyQpCI2HeH287wz0ZiCKS5ZvWDfuKX+twVw
         giUKPC1iGKmUzyK8MTA0j82kmVnypArPBdi5IZxFy47wtW2eTPtFE6WS+idTOJOi69Af
         8+FLwbkXj9QQcd4UKLY91sBnktDJ3IYRybkP2AGrG5v2KIoOJC8DV/n2N8PSmRvYEsIC
         aLWJcHqTFijifvPValgD9fsowKQvPSLRpU6EbPVdqRGj+Nl1zHszE4noDisfc2falMgu
         Y5jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796586214; x=1797191014;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WDouqzeSUG9mzV7Uf58VtPC0DmHjJoZtEwF0Ulo+c2k=;
        b=JuRk/4UFlL/13ipT33sQ9K710ZeDBChOCDi15lPGaosv8WhTiUoG+wA/K3X3veOMCk
         j+925gD1bKt0e/3HKYmi49jp7t+wNgF3J1Bi7C93MHIuz5jRV5eAthORkUOVwn6C4b0+
         uEP6YZprzoBxv+RQGUJRhK3Op+KSulewR8NtqfhbyUbKlIy01OcRbbUrfYc/GKqy3QkY
         eHBuX7aY4DgHU8m0sQEzO/jKnBvilqQs2k+EV9E89x8up0xI43SGWB4OgyPVJRhHW58R
         vzRO/Ruw1Dg0+SSBFM3+SZU6RQestngwWU/mcuM4XQRR1Tr9Wl1j1rp3N7bdqfwSIipS
         xnKQ==
X-Forwarded-Encrypted: i=1; AL+hErHHelGvbz9SPt2ihhJzp4dlslazrN9x2jd9bGxSPJw1CqzJDuYNoQcIAC42+uLkwPiRJQqf1x4psKWukg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHFYA388Kf2tf7fSNnW6kRB8+69+Bctug8Q8LYaHoiA91SxHzAt
	Squ5IhpJkJo6ypEtyomWjrTx2QvNOvKwDyo293uALzTi+RpIO1XMIScw
X-Gm-Gg: AZFdTZchI+/NU/fN1mw4TduunTAUdzcR9tvzzqCnDLWXkAYEdJNvXvhwneJx2eesOF+
	k9I4iwfXfKbPPZeo1+GsM945Oy9RauMHD7/aDMz7/53hXTxLMZHpRWoba06jZ0w3/NeYwQfTwwn
	t1rBbfvDlXzlKeUVmCgkTxKx9s9QRcJLsT71PMGrBsxh8dRc5ZY6591CCR9Rr8zIgh9CAZkRN3V
	JehtjqFP2LeuYhAR/xOENWkhaOGj7a43eSoaGzXP04nHTln00MDwq0P4L2uCQA9OehvVWWH9XOI
	Y+m6nJlZe6V8DsWPXiVzMdz1/5XyK3VjTrQxgcMSnoNV3CJL9d2k8V5WZrvV3EDKlBSlUUFRd45
	rvE4Gu31UJFq52DodESs39dnlTLG8CdsAC7BU7ks74f2KtKuyHrl74rEUG7fo3b95Fjp7P4DEqv
	1bbTHCbpELp6fUYUkIIBLZCD6btNow6ml0KGthbRwsk8/kDftPgbJciT12N1FnDwx6kfTweP6ca
	hcpyolPwGUio5zpv7XdqS4RKYxNFUtSaA9gO5xsZw+vJltE9iw7VR3PPFgrazGixlSxIWI1TKIZ
	rhoPq6L6OiJg+rHJTkA1WtU0IuDh/w==
X-Received: by 2002:a05:690c:6284:b0:8b4:cd96:e2e1 with SMTP id 00721157ae682-8b659dc869fmr42860117b3.3.1796586214413;
        Sun, 06 Dec 2026 11:43:34 -0800 (PST)
Received: from pop-os.UNKNOWN ([107.205.52.32])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660db6867sm36184407b3.33.2026.12.06.11.43.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 11:43:34 -0800 (PST)
From: Kevin Joyce <emujoyce@gmail.com>
To: Zamiul Rashid <zamiulrashid1@gmail.com>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: Kevin Joyce <emujoyce@gmail.com>,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] HID: compx: add battery reporting for Compx 2.4 GHz receivers
Date: Sun,  6 Dec 2026 14:41:18 -0500
Message-ID: <20261206194313.54472-1-emujoyce@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201-compx-keychron-battery-v1-1-d5210d82dd67@gmail.com>
References: <20261201-compx-keychron-battery-v1-1-d5210d82dd67@gmail.com>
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

Hi Zamiul, Jiri, Benjamin,

Funny coincidence: I submitted an unrelated patch adding
drivers/hid/hid-compx.c and CONFIG_HID_COMPX just three minutes before
this series [1].

Looking at both patches, we are targeting two different CompX hardware
families and protocols:

  - This patch: Telink-based CompX 248a:5b2f ("SSCYPL Wireless-Receiver"),
    using Feature report 0x0c (cmd 0x20, SET_REPORT + GET_REPORT).
  - My patch: Areson/CompX 25a7:fa09 / 25a7:fa0a dual-mode mice
    (Redragon M801P-RGB), using 17-byte checksummed Feature report 0x08
    requests + Input report 0x09 replies (cmds 0x03/0x04).

Jiri, Benjamin: how would you prefer we handle the naming overlap? I am
happy to either rename mine (e.g. hid-compx-25a7 or similar) or
coordinate with Zamiul on a single hid-compx.c that dispatches by
device/protocol via driver_data.

[1] https://lore.kernel.org/r/20261201041210.435540-1-emujoyce@gmail.com

Thanks,
Kevin
